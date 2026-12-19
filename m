Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DBCB606A32F
	for <linux-amlogic@archiver.kernel.org>; Sat, 19 Dec 2026 08:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xk6Y7Gbw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PGjLunIr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dbDpHDaUszt4s8vQL4aVM5SPfQRMYJ+IJhpI4WMy/LM=; b=xk6Y7GbwNj3EySAVEtuMpOKD1Y
	Wh9uHton32LzKEjkjUMFh0Wjkb/qayjFhFPWKQt1KyL/9t89dCa81GqnjftG6MyG71K/1U2MKlyHy
	qy3BAj0YxV3PYAtocovdb7SbAN+JhHChUxI5Ijdai0h65jxXj6bxzP6khtJS2FxdFYJVO0qn1/RaP
	Mg+OgY4ozpQiWVYPNjmnSD8IK+lrEKKbRQ+3dH/3H9oc8kb1Hy4QwfvQDifJmdFRPYPAWHhejYHf1
	kHx1AfJMCKHNN8/w8g9MlkTTfjEM/4Rf/H91DK+tlKR0ZG2kgQCn4UO1A7PJJsw2x+NPyNCrPeZv1
	XTyo699Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqF1-00000004RX5-0XIC;
	Sat, 19 Dec 2026 08:56:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqEy-00000004RWk-3cCJ
	for linux-amlogic@lists.infradead.org;
	Sat, 19 Dec 2026 08:56:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 063CF45538;
	Sat, 19 Dec 2026 08:56:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B48861F000D9;
	Sat, 19 Dec 2026 08:56:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797670590;
	bh=W5hnVuIXUgeB8VCwLtGuyPHWkeKWTm+XZBeNrh7hXQs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PGjLunIrJld55k8dsvRpEQgDuR05sIGi1EhNFib+ewgsJoPrv17LVMGkzIVLB9j10
	 xQ6j9dPVwc+hhH9H+bJ4pGjeh0L37/07N7WsgZTu5StDxaY0OVZqZ9e6YvwL0hazET
	 18Oik1AyOVpfmtQ03tQEQcjaCme/7hCum2R/3uXD5mpHscBaqCDxzAc3hJJmN7sIM4
	 q7Snj3J76I9+Snvj+CKp0yqtsFf7nO+30vU7BuDdMEyLCbDlGqENGw58X5vbPdaOMF
	 tWVbuLitHPx4S3qe/11VxD327bFGOdU7QJ9Wqs5eSdNM1UynEv6R2WVjzpbEmDV1Pi
	 F6Mw7+gv4HXEw==
Message-ID: <sashiko-outbox-279243@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] usb: dwc3: meson: g12a: free otg irq before
 disabling clocks
To: "Haoran Wang" <wanghr2026@mail.zgclab.edu.cn>
Cc: linux-usb@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <179767017350.10732.4839580406209202573@mail.zgclab.edu.cn>
References: <179767017329.10732.17414628640517495332@mail.zgclab.edu.cn>
 <179767017350.10732.4839580406209202573@mail.zgclab.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 08:56:30 +0000
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gdXNiOiBkd2MzOiBtZXNvbjog
ZzEyYTogRml4ZXMgdHJhaWxlciBjaXRlcyB3cm9uZyBjb21taXQKICBjOTk5OTMzNzZmNzIKLS0K
CmNvbW1pdCA5ZGQzMzJhNjFmODRlZWUzZTY1NzRkNmRiMTg5ZDQzYWQ0ODllMzU5CkF1dGhvcjog
SGFvcmFuIFdhbmcgPHdhbmdocjIwMjZAbWFpbC56Z2NsYWIuZWR1LmNuPgoKPiB1c2I6IGR3YzM6
IG1lc29uOiBnMTJhOiBmcmVlIG90ZyBpcnEgYmVmb3JlIGRpc2FibGluZyBjbG9ja3MKPgo+IFRo
ZSBPVEcgSUQgaW50ZXJydXB0IGhhbmRsZXIgcmVhZHMgdGhlIGdsdWUgcmVnaXN0ZXJzIGFuZCBt
dXN0IG5vdCBydW4KPiBhZnRlciByZW1vdmUoKSBkaXNhYmxlcyB0aGUgY2xvY2tzLiBBcyBhIGRl
dm0tbWFuYWdlZCBpbnRlcnJ1cHQgaXQgc3RheXMKPiBlbmFibGVkIHRocm91Z2ggdGhlIHRlYXJk
b3duLCBzbyBmcmVlIGl0IGZpcnN0IHdpdGggZGV2bV9mcmVlX2lycSgpLgo+Cj4gRml4ZXM6IGM5
OTk5MzM3NmY3MiAoInVzYjogZHdjMzogQWRkIEFtbG9naWMgRzEyQSBEV0MzIGdsdWUiKQo+IFNp
Z25lZC1vZmYtYnk6IEhhb3JhbiBXYW5nIDx3YW5naHIyMDI2QG1haWwuemdjbGFiLmVkdS5jbj4K
CltTZXZlcml0eTogTG93XQpDb21taXQgYzk5OTkzMzc2ZjcyICgidXNiOiBkd2MzOiBBZGQgQW1s
b2dpYyBHMTJBIERXQzMgZ2x1ZSIpIGRpZCBub3QKcmVnaXN0ZXIgYW4gT1RHIGludGVycnVwdCBo
YW5kbGVyOyBkd2MzX21lc29uX2cxMmFfaXJxX3RocmVhZCgpIGFuZCBpdHMKZGV2bV9yZXF1ZXN0
X3RocmVhZGVkX2lycSgpIGNhbGwgd2VyZSBhZGRlZCBsYXRlci4gIFNob3VsZCB0aGlzIGluc3Rl
YWQKYmU6CgogIEZpeGVzOiBmOTBkYjEwNzc5YWQgKCJ1c2I6IGR3YzM6IG1lc29uLWcxMmE6IEFk
ZCBzdXBwb3J0IGZvciBJUlEgYmFzZWQgT1RHIHN3aXRjaGluZyIpCgotLSAKU2FzaGlrbyBBSSBy
ZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzE3OTc2NzAxNzMyOS4xMDcz
Mi4xNzQxNDYyODY0MDUxNzQ5NTMzMkBtYWlsLnpnY2xhYi5lZHUuY24/cGFydD0xCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1h
aWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
