Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CDF606A322
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 22:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=18ZuJNuW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNFRrSHN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wnhQSJLimdnLuBC7vkVag3H1MAmo44cmDkn1RD5TDDQ=; b=18ZuJNuWLGG5XTjNQDDxgd4YKm
	5Df7XkFh0MJNpmFb4fhW20w+SFiZwk503FSFJGrwiI71KEVuIK8VqLyHHmJBHUx+1UtZVJQ5y0QUD
	LAadZgDfYNrRAJpbKS4tAgg9r1shINWuPK166v98NC9uFhKfLBwLEkVf+Zg94Hva7Nj1EkmNBnbck
	pXFgz8BWaeh8ZECTBOByPxR8hHu6JKybEJNQ8iQTzZik5WzwZR53WCOwEzD3G4A81gHI6JT+VPxvu
	9ya4X3MckQ8A2Y4iziUGbo5ICWt/TQ3NuMB29OTplCxY6hBaoJ/c9iaFxuSOg18J068HfWmhhKJDU
	qXf5zXPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZFBV-0000000G6kc-1DsK;
	Thu, 03 Dec 2026 22:21:49 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZFBU-0000000G6kW-0E4c
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 22:21:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8018E4457E;
	Thu,  3 Dec 2026 22:21:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27D441F000C2;
	Thu,  3 Dec 2026 22:21:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796336507;
	bh=x3qQQCC2DttjMM3mR39NaXZwVgG1lABISditHszmPCE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BNFRrSHNHD/tsC4skU6t8hGKaji04Exm4912O0f3tQ/CbeVAF4LqGOgPyQK1E1DQv
	 4j/jOljFCzFn4n0g7aeZmufKUv2hgnYyB4jaF6IY3o/yy6xsv9nI9wcZJDdIK1kiip
	 Y4vMCIJTLHrsOvGQVHhkKjzhRsBFkT8VlI89Zby7VLQ+0tayVIt2PVGz2WT/1XC0mt
	 4By6/hNqx9mEEagESc+3sHvnPFayAcLCdPyv3IggU0gPvFjV7AIu1PzgbzwRpFEmZH
	 B1xjgSuxE26VoR5zrYf3RlyY6j/mYyo8FmezptLsvBacOiDfoVNSIkyvPBBAVloe9+
	 ysLhgPOgWyMcg==
Message-ID: <sashiko-outbox-248738@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: amlogic: meson-sm1-khadas-vim3l: Enable
 NPU
To: "Daniel Drake" <ddrake@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261203-vim3l-npu-dts-v1-2-66070d7ff83e@baylibre.com>
References: <20261203-vim3l-npu-dts-v1-0-66070d7ff83e@baylibre.com>
 <20261203-vim3l-npu-dts-v1-2-66070d7ff83e@baylibre.com>
Date: Thu, 03 Dec 2026 22:21:46 +0000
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcG1kb21haW46IG1lc29u
LWVlLXB3cmM6IHNtMV9wd3JjX21lbV9ubmEgb25seSBtYXNrcyAweGZmIGluCiAgTkFOT1EgcmVn
cwotLQoKY29tbWl0IGEzMDQ0Nzg4Y2U1NTU0MmMyMGJmYWFkODgyN2M3ZGQ3ODA1NmNjOTIKQXV0
aG9yOiBEYW5pZWwgRHJha2UgPGRkcmFrZUBiYXlsaWJyZS5jb20+Cgphcm02NDogZHRzOiBhbWxv
Z2ljOiBtZXNvbi1zbTEta2hhZGFzLXZpbTNsOiBFbmFibGUgTlBVCgpUaGlzIGNvbW1pdCBlbmFi
bGVzIHRoZSBWSVBQaWNvIHYzIE5QVSBub2RlIG9uIHRoZSBLaGFkYXMgVklNM0wgYm9hcmQuCgo+
IGRpZmYgLS1naXQgYS9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvbWVzb24tc20xLWtoYWRh
cy12aW0zbC5kdHMgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvbWVzb24tc20xLWtoYWRh
cy12aW0zbC5kdHMKPiBpbmRleCA0ZTFlOWE1MDI2NjY2Li5mYmY1MTM2YzU2MzExIDEwMDY0NAo+
IC0tLSBhL2FyY2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9tZXNvbi1zbTEta2hhZGFzLXZpbTNs
LmR0cwo+ICsrKyBiL2FyY2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9tZXNvbi1zbTEta2hhZGFz
LXZpbTNsLmR0cwo+IEBAIC05NywzICs5Nyw3IEBAICZ1c2Igewo+ICAmc2RfZW1tY19hIHsKPiAg
CXNkLXVocy1zZHI1MDsKPiAgfTsKPiArCj4gKyZucHUgewo+ICsJc3RhdHVzID0gIm9rYXkiOwo+
ICt9OwoKW1NldmVyaXR5OiBNZWRpdW1dCkFyZSB0aGUgMHhmZiBtYXNrcyBpbiBzbTFfcHdyY19t
ZW1fbm5hIHN1ZmZpY2llbnQgZm9yIHRoZSBTOTA1RDMgTlBVPwoKRW5hYmxpbmcgbnB1IG9uIEto
YWRhcyBWSU0zTCBpcyB0aGUgZmlyc3QgaW4tdHJlZSBTTTEgdXNlciBvZgpQV1JDX1NNMV9OTkFf
SUQuICBVbmxpa2UgZXZlcnkgb3RoZXIgdGFibGUgZW50cnkgaW4KZHJpdmVycy9wbWRvbWFpbi9h
bWxvZ2ljL21lc29uLWVlLXB3cmMuYywgc20xX3B3cmNfbWVtX25uYSB1c2VzIHJhdyAweGZmCm1h
c2tzIGluc3RlYWQgb2YgR0VOTUFTSygpOgoKZHJpdmVycy9wbWRvbWFpbi9hbWxvZ2ljL21lc29u
LWVlLXB3cmMuYzoKc3RhdGljIGNvbnN0IHN0cnVjdCBtZXNvbl9lZV9wd3JjX21lbV9kb21haW4g
c20xX3B3cmNfbWVtX25uYVtdID0gewoJeyBISElfTkFOT1FfTUVNX1BEX1JFRzAsIDB4ZmYgfSwK
CXsgSEhJX05BTk9RX01FTV9QRF9SRUcxLCAweGZmIH0sCn07CgptZXNvbl9lZV9wd3JjX29uKCkg
YW5kIG1lc29uX2VlX3B3cmNfb2ZmKCkgb25seSB0b3VjaCB0aGUgbWFza2VkIGJpdHMsCmxlYXZp
bmcgYml0cyAzMTo4IHVuY2hhbmdlZC4gIE9uIGcxMmFfcHdyY19tZW1fbm5hLCBsZWF2aW5nIHVw
cGVyIGJpdHMKdW5tYXNrZWQgY2F1c2VkIE5QVSBoYW5ncyB1bnRpbCBjb21taXQgYjEzMTMyOWI5
YmZiICgicG1kb21haW46IGFtbG9naWM6CkZpeCBtYXNrIGZvciB0aGUgc2Vjb25kIE5OQSBtZW0g
UEQgZG9tYWluIikgc2V0IGJvdGggdG8gR0VOTUFTSygzMSwgMCkuCgpJZiBTOTA1RDMgdXNlcyBi
aXRzIDMxOjggZm9yIE5OQSBTUkFNIHBvd2VyLWRvd24sIG1lc29uX2VlX3B3cmNfb24oKSB3aWxs
CmxlYXZlIHRob3NlIGJhbmtzIHBvd2VyZWQgZG93biBhbmQgY2F1c2UgTlBVIGhhbmdzIG9yIGZh
dWx0cywgd2hpbGUKbWVzb25fZWVfcHdyY19vZmYoKSB3aWxsIGZhaWwgdG8gcG93ZXIgdGhlbSBk
b3duLiAgU2hvdWxkIHRoZSBtYXNrcyBiZQp2ZXJpZmllZCBhZ2FpbnN0IHRoZSBTOTA1RDMgZG9j
dW1lbnRhdGlvbiBvciB2ZW5kb3IgQlNQPwoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBz
Oi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwMy12aW0zbC1ucHUtZHRzLXYxLTAtNjYw
NzBkN2ZmODNlQGJheWxpYnJlLmNvbT9wYXJ0PTIKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFt
bG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
