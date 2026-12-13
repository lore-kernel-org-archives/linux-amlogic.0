Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE9E7606A31D
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 11:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I7/O+zcX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oqPoGZl8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RJPeOs+HuVDASzvPVUnV5k/8+AOH/HXkQ72xSiOy4DA=; b=I7/O+zcXEEbgQXshk4uCpzigbI
	HWP39MuNyeD+B5v1TpxFB1sEn+FDU0MY70YG2U+NgSDgMyvMyUCiusfkO6WQ0nJskScqJWi2hAmEW
	ZrCAXm9Z4iM4av1EKS/Syfv2Atg9hB7+UZv7JPaPjAaVVFPCikD5otQLjJBCNvYkiYl8E7kPJ04xb
	cfGPpCRFBh0BDPbkKILy1KSfix+32GfDr/7rVl+sOY3uC0BVI4O1iTBwDCzbXL+MwENX3kdd+WEG+
	1To/QIF6awaY/RMCU17pu1KTilirKr5GOQ+5HS08c3uf5ZxFaU2tTpEosd4uNd6arEhxjQ2Imja1R
	01JefooQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchoF-00000004ibG-379G;
	Sun, 13 Dec 2026 11:32:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchoE-00000004iar-2c52;
	Sun, 13 Dec 2026 11:32:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 07D3241FE6;
	Sun, 13 Dec 2026 11:32:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 754331F00936;
	Sun, 13 Dec 2026 11:32:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161525;
	bh=n1rGYK6Dqbe+i4mSeuBdfYxB/CmKm4QXuTfS2+/TZwY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oqPoGZl8uipXW1igiEFgnBQyd9m8VQzrntLcOed5WKVZDip1GdAegKLPY1egAMstO
	 gf8XyscX/ot5IKDyLFUxEViQPwcI3ULlLu6alIfqSkPlbRTpivvReNuEpUCIZbvduo
	 RCr6rdARRcdGDOmRZEg2BZTdmY0PTGtcw5pleYlmqiiPHe6zbvHfkUD6Y6WKhqqd2K
	 d7D+xbLXzv/EJDR0bQPAD5of4jC67M8kXMLtbcQRM+nIgONerMUzTjOKR5pTKH42s9
	 fJjKwVyxZOvwVWvMKHufSWYsYbvOWdwKZd4gS37M1SQtICvtykKDkZDlZSppl5/FTL
	 5h5WqcSa3c5bQ==
Message-ID: <sashiko-outbox-266696@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 06/10] arm64: dts: amlogic: khadas-vim4: enable the
 USB ports
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261213112510.961141-7-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
 <20261213112510.961141-7-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 11:32:05 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gYXJtNjQ6IGR0czoga2hhZGFz
LXZpbTQ6IHVzYjEgaGFyZGNvZGVzIGhvc3QgZHJfbW9kZSBvbgogIGR1YWwtcm9sZSBwb3J0Ci0t
Cgpjb21taXQgMWMxN2QyMjEzZmU0MmFiOGM3NDg0NmFjYmExMGIyMjlkYzhhMzM2ZApBdXRob3I6
IEx1Y2FzIFRhbnVyZSA8dGFudXJlQGxpbnV4LmNvbT4KCmFybTY0OiBkdHM6IGFtbG9naWM6IGto
YWRhcy12aW00OiBlbmFibGUgdGhlIFVTQiBwb3J0cwoKVGhpcyBjb21taXQgZW5hYmxlcyB0aGUg
dXNiMCBhbmQgdXNiMSBjb250cm9sbGVycyBpbiBob3N0IG1vZGUgb24gdGhlCktoYWRhcyBWSU00
IGFuZCBob29rcyB1cCB0aGUgNVYgcmVndWxhdG9yIHN1cHBseSBmb3IgdXNiMl9waHkwLgoKPiBk
aWZmIC0tZ2l0IGEvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL2FtbG9naWMtdDctYTMxMWQy
LWtoYWRhcy12aW00LmR0cyBiL2FyY2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9hbWxvZ2ljLXQ3
LWEzMTFkMi1raGFkYXMtdmltNC5kdHMKPiBpbmRleCA5MWY4MWY3OTQ5YmY4Li4zMTg2OGExYjRk
NGZhIDEwMDY0NAo+IC0tLSBhL2FyY2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9hbWxvZ2ljLXQ3
LWEzMTFkMi1raGFkYXMtdmltNC5kdHMKPiArKysgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9n
aWMvYW1sb2dpYy10Ny1hMzExZDIta2hhZGFzLXZpbTQuZHRzCj4gQEAgLTQ3NSw2ICs0NzUsMjAg
QEAgJnVhcnRfYSB7CgpbIC4uLiBdCgo+ICsmdXNiMSB7Cj4gKwlkcl9tb2RlID0gImhvc3QiOwo+
ICsJc3RhdHVzID0gIm9rYXkiOwo+ICt9OwoKW1NldmVyaXR5OiBMb3ddClNob3VsZCAmdXNiMSB1
c2UgZHJfbW9kZSA9ICJvdGciIG9yIG9taXQgZHJfbW9kZSBpbnN0ZWFkIG9mIHNldHRpbmcKZHJf
bW9kZSA9ICJob3N0Ij8KClRoZSBVU0ItQyBwb3J0IG9uIHVzYjEgaXMgZHVhbC1yb2xlIGhhcmR3
YXJlLCBhbmQgeGhjaS1wbGF0IGRvZXMgbm90IHJlYWQKZHJfbW9kZSwgc28gZm9yY2luZyAiaG9z
dCIgaGFzIG5vIGVmZmVjdCBvbiBjdXJyZW50IGhvc3Qtb25seSBvcGVyYXRpb24uClNpbmNlIHVz
Yi1kcmQueWFtbCBhbHJlYWR5IGRlZmF1bHRzIGRyX21vZGUgdG8gIm90ZyIgd2hlbiBvbWl0dGVk
LCBzZXR0aW5nCiJob3N0IiBoZXJlIGVuY29kZXMgYSB0ZW1wb3JhcnkgZHJpdmVyIGxpbWl0YXRp
b24gaW50byB0aGUgRFRCLgoKT25jZSBkZXZpY2Ugb3IgT1RHIHN1cHBvcnQgaXMgYWRkZWQgZm9y
IGFtbG9naWMsdDctdXNiLCBhIEtoYWRhcyBWSU00CmJvb3RpbmcgYSBuZXdlciBrZXJuZWwgd2l0
aCB0aGlzIERUQiB3b3VsZCByZW1haW4gbG9ja2VkIHRvIGhvc3Qtb25seQptb2RlIGFuZCByZXF1
aXJlIGEgRFRCIHVwZGF0ZS4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hp
a28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTMxMTI1MTAuOTYxMTQxLTEtdGFudXJlQGxpbnV4LmNv
bT9wYXJ0PTYKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFk
Lm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFt
bG9naWMK
