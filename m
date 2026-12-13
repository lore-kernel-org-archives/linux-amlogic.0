Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2205606A31D
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 11:37:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bDIL/QLr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LjggbMfs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5Vcq4rZuVErN6gvvLrdXzuhq+ZmpsS5Z+JwwQGouIHU=; b=bDIL/QLrWyInUhdn/b5b0yR0u1
	MpX/Bw6OGg6jF0MG3pmHxQe3RwLaCOT0tBtHfl3fQ9OZN0PSeLtPFkgHav7suWhR9kSSC2FlSiyln
	qw/3C5+DNitXS++yG57Ybygazbeb2ogUe2SVd+hYNU/8ehDk/2sqhdS9tvSYDxswTHI5nrbm7zKvQ
	ghf0RBG2llsDENc8TfBHZyHVKRNKbi0e9EsImZjxBra8jankNM6FDbGvrNJp/wx+W8fUZiEBWRGGk
	4tuDhb/1ALa1vVs+HmYnQacDfMuuBlgi9BzX3gFXY1JpqnAgPYuhzTUNmC+W8Sx6UXpSu8kYDlVZG
	mZw4jmVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchtq-00000004lmy-44K4;
	Sun, 13 Dec 2026 11:37:54 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchtp-00000004lmg-4A5D;
	Sun, 13 Dec 2026 11:37:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 70BBF60116;
	Sun, 13 Dec 2026 11:37:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B004A1F00936;
	Sun, 13 Dec 2026 11:37:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161873;
	bh=rn2qQHk7JiYF7iQa/Gjgkzj7p0AjH1zC0VQ1vHgHauc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LjggbMfsZ48M0U0hyBNDKSTZVM33qXnimf1wP3cWSByAfm6G8rZy7Rfovrs2sO5rL
	 0m75cURkUNlp4dsSfDmAEZZukBTywCldiEi4w/38j/FkJnfv5WAsBwR3wAiwDgsR1Q
	 AaL8Hx3NQjAcVG35yY6QHI/z+LH8imIyh/v5y7BsjMaPyrcO4SvP1BjbmZ9TbErDgx
	 P17AfdukQhe2huv8O8vJ2j3c5vxMFm6RODyen02aRXfjzs9UUwNUfBa+zP94F2muWO
	 PW98LiZYPBhQoRrquzYQHZwMsDabk1iqjDIJczRJiUepTheb7h103z0DbI4NE0H8Pa
	 xSQycUctLrR/Q==
Message-ID: <sashiko-outbox-266704@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/10] clk: meson: t7: add a rate table to the PCIe
 PLL
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261213112510.961141-10-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
 <20261213112510.961141-10-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 11:37:52 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gY2xrOiBtZXNvbjogdDc6IG1p
c3NpbmcgRml4ZXMgdGFnIGZvciB0N19wY2llX3BsbF9kY28gcmF0ZSB0YWJsZQogIGZpeAotLQoK
Y29tbWl0IGY5ZDI2ZTAwOWExMzNkOGI0ZjY1ZTUyMWQ5ODkzYzNiMWE2OGU4ZWYKQXV0aG9yOiBM
dWNhcyBUYW51cmUgPHRhbnVyZUBsaW51eC5jb20+Cgo+IGNsazogbWVzb246IHQ3OiBhZGQgYSBy
YXRlIHRhYmxlIHRvIHRoZSBQQ0llIFBMTAo+Cj4gVGhlIFBDSWUgUExMIG9mIHRoZSBBbWxvZ2lj
IFQ3IGhhcyBubyBsaXN0IG9mIHRoZSByYXRlcyBpdCBzdXBwb3J0cywKPiBzbyBldmVyeSByZXF1
ZXN0IHRvIHNldCBpdHMgcmF0ZSwgb3IgdGhlIHJhdGUgb2YgYSBjbG9jayBiZWxvdyBpdCwKPiBm
YWlscy4gQSBkZXZpY2UgdHJlZSB0aGF0IGFza3MgZm9yIHRoZSAxMDBNSHogUENJZSByZWZlcmVu
Y2UgY2xvY2sKPiB3aXRoIGFzc2lnbmVkLWNsb2NrLXJhdGVzIGdldHMgYW4gZXJyb3IgaW4gdGhl
IGJvb3QgbG9nIHdoZW4gdGhlCj4gYm9vdGxvYWRlciBsZWZ0IHRoZSBQTEwgYXQgYW5vdGhlciBy
YXRlLiBXaGVuIHRoZSBQTEwgaXMgb2ZmIGF0IGJvb3QsCj4gdGhlIHJlcXVlc3QgaXMgaWdub3Jl
ZCB3aXRob3V0IGEgbWVzc2FnZS4KPgo+IFRoZSBQTEwgcnVucyBhdCBhIHNpbmdsZSBzZXR0aW5n
LCB3cml0dGVuIHdoZW4gaXQgaXMgZW5hYmxlZC4KPiBEZXNjcmliZSB0aGF0IHNldHRpbmcsIGFz
IHRoZSBHMTJBIFBDSWUgUExMIGRvZXMuCj4KPiBTaWduZWQtb2ZmLWJ5OiBMdWNhcyBUYW51cmUg
PHRhbnVyZUBsaW51eC5jb20+CgpbU2V2ZXJpdHk6IExvd10KVGhpcyBmaXhlcyB0aGUgbWlzc2lu
ZyByYXRlIHRhYmxlIG9uIHQ3X3BjaWVfcGxsX2Rjby4gIFNob3VsZCB0aGlzCmluY2x1ZGU6Cgog
IEZpeGVzOiAxNDBmMDc0YzMxMjcgKCJjbGs6IG1lc29uOiB0NzogYWRkIHN1cHBvcnQgZm9yIHRo
ZSBUNyBTb0MgUExMIGNsb2NrIikKCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nh
c2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTMxMTI1MTAuOTYxMTQxLTEtdGFudXJlQGxpbnV4
LmNvbT9wYXJ0PTkKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFk
ZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LWFtbG9naWMK
