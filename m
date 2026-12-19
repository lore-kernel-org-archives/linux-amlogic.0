Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD3E7606A32F
	for <linux-amlogic@archiver.kernel.org>; Sat, 19 Dec 2026 09:01:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oWKTknIq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P8eBg5um
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DUIjDqHTa8Sc7NAhcap1TDidsU4SAhtsSb8M5EPu/Js=; b=oWKTknIqOEwXggBCNwG1v1rOsE
	uU6ApV7C+u/uK+4fmeNKMk1ANMkNYc2s4hSj6P7BXObizNgue92R8Dwp984futeLZ8DY7EnXJyPu4
	0pTD1GdqOvGWe5XU32sZ/WEdiECBNA+T8KN3zZQF3dddb9YSRRLmd5KXTL+RDan2m1MHHI0+Ol8w9
	jcMSwoYyezQbMigXIqgJunwP8ivRJqoS64kIbvCiBFemmoWIxKlBArYW3vVg9zvVhs6wU8C7X+1L/
	a0/CaXwXw2WTyWnVz1Xj4DK7JQdbHYAhl4tCIfjQvqZYByKLcwC8ecMKiU+NSIoBIT0V3OqN3AXyi
	ah8oXP2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqJa-00000004RuE-2dTA;
	Sat, 19 Dec 2026 09:01:18 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqJZ-00000004Rtw-0UZf
	for linux-amlogic@lists.infradead.org;
	Sat, 19 Dec 2026 09:01:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7A801422B7;
	Sat, 19 Dec 2026 09:01:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 394211F000D9;
	Sat, 19 Dec 2026 09:01:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797670876;
	bh=u8K+yuFmWcUAUp5c7ualpQNM3xrqhafKU53c9tvivqk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P8eBg5um8Jga011v9Lih/1Jwlg4XoZ+Exe1+CYRqyiL8fmZnpGw0/XiMViLw2JBwb
	 7Rp5/4sRKcM63b5Z5v2CJTWoaM6g6R68WDcoVdu0Xgwb49iikQonca18m9W/1AIN2x
	 JDZ4sjFRy1ny5iiA/D8t1E+s+lNLACi78Ug/3YrvmLH0F0kNernkxaWGXN2P59zL27
	 1gNrJTO3MtQ3CquIu3ABK/g1uGhVMA0nhIsgRvFDyrXs1VOfM4yY3QYXabdsPseBpg
	 Oj7sFf1SUTd8AVuFAQ394RGtBdkk43mpzm2pI96+11VPgTSK/ZdsTniuTSH3jiM88P
	 DVB8TPjuD1xcA==
Message-ID: <sashiko-outbox-279249@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] usb: dwc3: meson: g12a: disable vbus on removal
To: "Haoran Wang" <wanghr2026@mail.zgclab.edu.cn>
Cc: linux-usb@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <179767017371.10732.13735176267946686648@mail.zgclab.edu.cn>
References: <179767017329.10732.17414628640517495332@mail.zgclab.edu.cn>
 <179767017371.10732.13735176267946686648@mail.zgclab.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 09:01:15 +0000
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gdXNiOiBkd2MzOiBtZXNvbi1n
MTJhOiBpbmFjY3VyYXRlIHBtX3J1bnRpbWVfZGlzYWJsZSgpIGNsYWltIGluCiAgY29tbWl0IG1l
c3NhZ2UKLS0KCmNvbW1pdCA3MWMzZjdmMmI5OWRlZmQwOTVkODdjNzZhNjNmMjFlZDRkMzM2MzFi
CkF1dGhvcjogSGFvcmFuIFdhbmcgPHdhbmdocjIwMjZAbWFpbC56Z2NsYWIuZWR1LmNuPgoKdXNi
OiBkd2MzOiBtZXNvbjogZzEyYTogZGlzYWJsZSB2YnVzIG9uIHJlbW92YWwKClRoaXMgY29tbWl0
IHJlc3RyaWN0cyBlbmFibGluZyB0aGUgdmJ1cyByZWd1bGF0b3IgaW4KZHdjM19tZXNvbl9nMTJh
X3Byb2JlKCkgdG8gaG9zdCBtb2RlIGFuZCBkaXNhYmxlcyBpdCBpbiB0aGUgc2FtZQpjb25kaXRp
b24gaW4gZHdjM19tZXNvbl9nMTJhX3JlbW92ZSgpLgoKPiBUaGUgdmJ1cyByZWd1bGF0b3IgZW5h
YmxlZCBieSBwcm9iZSgpIGlzIG5ldmVyIGRpc2FibGVkIG9uIHJlbW92YWwsIGFuZAo+IHBtX3J1
bnRpbWVfZGlzYWJsZSgpIGtlZXBzIHRoZSBzdXNwZW5kIGNhbGxiYWNrIGZyb20gZG9pbmcgaXQs
IHNvIFZCVVMKPiBzdGF5cyBwb3dlcmVkIGFmdGVyIHVuYmluZC4KCltTZXZlcml0eTogTG93XQpJ
cyB0aGUgZXhwbGFuYXRpb24gYWJvdXQgcG1fcnVudGltZV9kaXNhYmxlKCkgYWNjdXJhdGU/Cgpk
d2MzX21lc29uX2cxMmFfc3VzcGVuZCgpIGlzIGEgc3lzdGVtIHNsZWVwIGNhbGxiYWNrIHJlZ2lz
dGVyZWQgdmlhClNFVF9TWVNURU1fU0xFRVBfUE1fT1BTKCksIHNvIHJlbW92YWwgZG9lcyBub3Qg
aW52b2tlIGl0IGFuZApwbV9ydW50aW1lX2Rpc2FibGUoKSBkb2VzIG5vdCBibG9jayBpdC4KClRo
ZSBydW50aW1lIFBNIGNhbGxiYWNrIGR3YzNfbWVzb25fZzEyYV9ydW50aW1lX3N1c3BlbmQoKSBv
bmx5IGRpc2FibGVzCmNsb2NrcyBhbmQgbmV2ZXIgZGlzYWJsZXMgcHJpdi0+dmJ1cy4KCi0tIApT
YXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMTc5NzY3
MDE3MzI5LjEwNzMyLjE3NDE0NjI4NjQwNTE3NDk1MzMyQG1haWwuemdjbGFiLmVkdS5jbj9wYXJ0
PTIKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4
LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpo
dHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
