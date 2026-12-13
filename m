Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7819F606A33A
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 10:18:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t3lZhs6G;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kL9fkzvL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3T/jKxz9p3fNQg/kBmVDoHY/ea6IFiXWAybfIEWUDnA=; b=t3lZhs6G7uwCgxvTtKHrUtzS3M
	kAhpDujheb76LYRIoJRTN6jf48jmzBVrdrpaBt79cCEw/msRz73pO4/rMX+RzEwdr7NAedi3wRvYD
	bQaZGABh+E5EKiZwGXmBzxMZDCVjR0MM3ihwcMRDcEqHYDcWwgjZi3UpwlbB1DIR7zBt1ntQRnWHS
	hJLkYwBvytqLXOu1KYLT2STbM5X3b5ze6g5qxfBO2jDk5vDuf/OLfOt+mFmHx0/AKNdXki0p6xkmB
	xAzRPDZbO4cLolE10QKlBFycq8XdUqTr+yvFWvJ7m7jp6pxoT91hfAA4yON3OE/vL9vy+1m3NJdJ6
	go5g0gbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgex-00000004ZTG-0vdQ;
	Sun, 13 Dec 2026 10:18:27 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgeu-00000004ZSr-49sC;
	Sun, 13 Dec 2026 10:18:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5E05960AA6;
	Sun, 13 Dec 2026 10:18:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7762D1F00936;
	Sun, 13 Dec 2026 10:18:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797157104;
	bh=NGLy8OEjf5eSwOnrOhA+XUDPb+w91sEw163D0+KFhNM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kL9fkzvLTF/pHKFvUiurWBk75H4jCV5ZXqrNIfF2p9Rbj0stGOEmR7ptrIIEsxe4b
	 Q3ZXDNd37UIek011TSDq1JXdN3o6VdxaCM8xhONaLCXLMkyeuVGgZO6F5jHLLk67xX
	 qt/bvafRpR7EG/vmCd3iHA7o7TfGqRK+YS3jUm8VMylv32iEWGUt66oqxJayiOKezT
	 rqgJXuP+ojaMSgrfKtxGUDjpY7M6hCE9To3FqsQ+iXCGSH5+582cc+vKCL0tRwNouS
	 XFaGxVV8DC0voZbuMVZRHKkqZxZz7Dvy7VDl2coWdNcNCetRlLlmxRNaJ4yAeDFlHQ
	 vdeVjqV81L/AA==
Message-ID: <sashiko-outbox-266623@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 22/22] arm64: dts: amlogic: t7: khadas-vim4: enable
 the GPU
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261213100421.907799-23-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-23-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 10:18:23 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gYXJtNjQ6IGR0czogYW1sb2dp
YzogdDc6IGtoYWRhcy12aW00OiAmbWFsaSBub2RlIG91dCBvZgogIGFscGhhYmV0aWNhbCBvcmRl
cgotLQoKY29tbWl0IDU1MmZlZGU0OGJiMTViYzg4MGVjNzMwNTE1NDU3MDAyNzRlYjBjNzkKQXV0
aG9yOiBMdWNhcyBUYW51cmUgPHRhbnVyZUBsaW51eC5jb20+Cgphcm02NDogZHRzOiBhbWxvZ2lj
OiB0Nzoga2hhZGFzLXZpbTQ6IGVuYWJsZSB0aGUgR1BVCgpUaGlzIGNvbW1pdCBlbmFibGVzIHRo
ZSBNYWxpIEdQVSBub2RlIG9uIHRoZSBLaGFkYXMgVklNNCBib2FyZCBhbmQgYXNzaWducwppdHMg
dmRkX2dwdSBwb3dlciBzdXBwbHkuCgo+IGRpZmYgLS1naXQgYS9hcmNoL2FybTY0L2Jvb3QvZHRz
L2FtbG9naWMvYW1sb2dpYy10Ny1hMzExZDIta2hhZGFzLXZpbTQuZHRzIGIvYXJjaC9hcm02NC9i
b290L2R0cy9hbWxvZ2ljL2FtbG9naWMtdDctYTMxMWQyLWtoYWRhcy12aW00LmR0cwo+IGluZGV4
IDc0MDlmM2I1MWQ4OTIuLmY2OWEzMTU4YzRkNmYgMTAwNjQ0Cj4gLS0tIGEvYXJjaC9hcm02NC9i
b290L2R0cy9hbWxvZ2ljL2FtbG9naWMtdDctYTMxMWQyLWtoYWRhcy12aW00LmR0cwo+ICsrKyBi
L2FyY2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9hbWxvZ2ljLXQ3LWEzMTFkMi1raGFkYXMtdmlt
NC5kdHMKPiBAQCAtMjk5LDYgKzI5OSwxMSBAQCBtYXAgewo+ICAJfTsKPiAgfTsKPiAgCj4gKyZt
YWxpIHsKPiArCW1hbGktc3VwcGx5ID0gPCZ2ZGRfZ3B1PjsKPiArCXN0YXR1cyA9ICJva2F5IjsK
PiArfTsKPiArCj4gICZncHVfdGhlcm1hbCB7Cj4gIAl0cmlwcyB7Cj4gIAkJZ3B1X2FjdGl2ZTog
Z3B1LWFjdGl2ZSB7CgpbU2V2ZXJpdHk6IExvd10KU2hvdWxkICZtYWxpIGJlIHBsYWNlZCBiZXR3
ZWVuICZpMmNfbV9hb19hIGFuZCAmbm5hX3RoZXJtYWwgdG8gcHJlc2VydmUKYWxwaGFiZXRpY2Fs
IG9yZGVyPwoKQWxsIGV4aXN0aW5nICZsYWJlbCBvdmVycmlkZXMgaW4gdGhpcyBib2FyZCBEVFMg
YXJlIHNvcnRlZCBhbHBoYWJldGljYWxseQoocGVyIERvY3VtZW50YXRpb24vZGV2aWNldHJlZS9i
aW5kaW5ncy9kdHMtY29kaW5nLXN0eWxlLnJzdCksIGFuZCBwbGFjaW5nCiZtYWxpIGJldHdlZW4g
JmE3M190aGVybWFsIGFuZCAmZ3B1X3RoZXJtYWwgYWxzbyBkb2VzIG5vdCBtYXRjaCB0aGUgU29D
CkRUU0kgb3JkZXIuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRl
di8jL3BhdGNoc2V0LzIwMjYxMjEzMTAwNDIxLjkwNzc5OS0xLXRhbnVyZUBsaW51eC5jb20/cGFy
dD0yMgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGlu
dXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3Jn
Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dp
Ywo=
