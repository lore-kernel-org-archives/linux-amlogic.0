Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D0B606A32D
	for <linux-amlogic@archiver.kernel.org>; Fri, 18 Dec 2026 19:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OTi4rjlV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jc7VelzX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a8pSCA8sm7X24OWA8SZ71BL4cNA/giz7lEAPfh9tzO4=; b=OTi4rjlV8xlXCPrUb+Zq3uJkR1
	QKOb5wX+O/q3LK69+nTxebm7zYD+K7KrVn784jrqyDSK3t9IRYIG8ENaRy3OO3XKGRZHugpfgt8j0
	SUsHo0BOez0YVtjRiODD3IAshbYVGrDzhN8RIRd0vKCu7oegF/oDNUEYwfrbzutq9n9pKG7lQVSyS
	2/G5AbvGI43Wro0O+F3pGvpEiTARpHfKZk4sRtHyz6JckU6lgD3g2LhKX++xpR/n9Yl4oT4o49onO
	2V1AlYQT+xNIbscS2dWrB7A4moCHZbSHyLpiohzRV4GkxgxAHe10DdzbawLvDbUx5GRpccpAw9DOi
	tvQWFslw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedSo-00000003Vx5-0E9b;
	Fri, 18 Dec 2026 19:17:58 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedSn-00000003Vwz-1hV3
	for linux-amlogic@lists.infradead.org;
	Fri, 18 Dec 2026 19:17:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B11314182F;
	Fri, 18 Dec 2026 19:17:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7007E1F000D9;
	Fri, 18 Dec 2026 19:17:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621476;
	bh=NQ+AH2QXFYG17dsqRtDCPnb5a5b2oSAcF9UjQJx1wiU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Jc7VelzXs/gYtWb30I4XnLunBghZ2PxxkVkqH1d+UaQQllGbkoz5ZWo072vaKPpZq
	 TkwFdt+PVy41ogjggUuxJf0JnjwnXj+ojc9TPeShynbIm4s4CoLqLdbXtm+ykrv72G
	 IcC9cflEWOPY6h6HPYYXfqO825wPrdNQ/YM55NSBsvi3OuMG2B1vSjjD6W/CHSQ7r4
	 iRuvPnG4znMNhOETvaRZnrAWy9RPEnfrHx8gjEJehHHmkqGD7TwuusHFJVzYTgSsMK
	 WvDMXsdVrWRV8ELK43RLjnLgkMZQFRdgTXlw/i6f1V0zxVDQ5l6qzQIAn3kyGystYF
	 pCEZnPsVHQfdw==
Message-ID: <sashiko-outbox-278494@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/9] clk: rockchip: cpu: add determine_rate() to the cpu
 clock
To: "Jerome Brunet" <jbrunet@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-7-3c515a04a7f4@baylibre.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-7-3c515a04a7f4@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:17:56 +0000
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gY2xrOiByb2NrY2hpcDog
dW5wYWlyZWQgUFJFX1JBVEVfQ0hBTkdFIG9uIGFybWNsayB3aGVuCiAgY2xrc2VsMCBpcyBub24t
emVybwotLQoKY29tbWl0IDY5Y2U5NmYzYTMzNjg5NGY0ZDUwOTNlZjdkMWVlNjc1NGEzYmEzZjEK
QXV0aG9yOiBKZXJvbWUgQnJ1bmV0IDxqYnJ1bmV0QGJheWxpYnJlLmNvbT4KCmNsazogcm9ja2No
aXA6IGNwdTogYWRkIGRldGVybWluZV9yYXRlKCkgdG8gdGhlIGNwdSBjbG9jawoKVGhpcyBjb21t
aXQgc2V0cyBjbGtfaHdfZGV0ZXJtaW5lX3JhdGVfbm9fcmVwYXJlbnQoKSBhcyB0aGUgZGV0ZXJt
aW5lX3JhdGUKY2FsbGJhY2sgb24gcm9ja2NoaXBfY3B1Y2xrX29wcy4KCj4gZGlmZiAtLWdpdCBh
L2RyaXZlcnMvY2xrL3JvY2tjaGlwL2Nsay1jcHUuYyBiL2RyaXZlcnMvY2xrL3JvY2tjaGlwL2Ns
ay1jcHUuYwo+IGluZGV4IDhhYmVmYjE3ZTg1MzkuLjFhZTFhMTI5ZWQ2YzUgMTAwNjQ0Cj4gLS0t
IGEvZHJpdmVycy9jbGsvcm9ja2NoaXAvY2xrLWNwdS5jCj4gKysrIGIvZHJpdmVycy9jbGsvcm9j
a2NoaXAvY2xrLWNwdS5jCj4gQEAgLTkxLDggKzkxLDE0IEBAIHN0YXRpYyB1bnNpZ25lZCBsb25n
IHJvY2tjaGlwX2NwdWNsa19yZWNhbGNfcmF0ZShzdHJ1Y3QgY2xrX2h3ICpodywKPiAgCXJldHVy
biBwYXJlbnRfcmF0ZSAvIChjbGtzZWwwICsgMSk7Cj4gIH0KPiAgCj4gKy8qCj4gKyAqIFRoZSBj
b3JlIGRpdmlkZXIgb25seSBzbG93cyB0aGUgY2xvY2sgZG93biB3aGlsZSBpdCBydW5zIGZyb20g
dGhlIGFsdGVybmF0ZQo+ICsgKiBwYXJlbnQ6IGEgcmF0ZSBjaGFuZ2UgbGVhdmVzIGl0IGF0IDEs
IHNvIHRoZSByYXRlIHRvIGFzayBvZiB0aGUgcGFyZW50IGlzCj4gKyAqIHRoZSByYXRlIGFza2Vk
IG9mIHRoaXMgY2xvY2suCj4gKyAqLwo+ICBzdGF0aWMgY29uc3Qgc3RydWN0IGNsa19vcHMgcm9j
a2NoaXBfY3B1Y2xrX29wcyA9IHsKPiAgCS5yZWNhbGNfcmF0ZSA9IHJvY2tjaGlwX2NwdWNsa19y
ZWNhbGNfcmF0ZSwKPiArCS5kZXRlcm1pbmVfcmF0ZSA9IGNsa19od19kZXRlcm1pbmVfcmF0ZV9u
b19yZXBhcmVudCwKPiAgfTsKCltTZXZlcml0eTogTWVkaXVtXQpDYW4gYWRkaW5nIGRldGVybWlu
ZV9yYXRlIHdpdGhvdXQgYSBzZXRfcmF0ZSBjYWxsYmFjayBjYXVzZSBjbGtfc2V0X3JhdGUoKQpv
biBhcm1jbGsgdG8gc2VuZCB1bnBhaXJlZCBQUkVfUkFURV9DSEFOR0Ugbm90aWZpY2F0aW9ucyB3
aGVuIGNsa3NlbDAgaXMKbm9uLXplcm8/CgpJZiBjbGtzZWwwIGlzIG5vbi16ZXJvIChmb3IgZXhh
bXBsZSBhZnRlciBib290bG9hZGVyIGhhbmRvZmYpIGFuZApjbGtfc2V0X3JhdGUoKSByb3VuZHMg
b24gdGhlIHBhcmVudCBQTEwgdG8gaXRzIGN1cnJlbnQgcmF0ZSwKcm9ja2NoaXBfY3B1Y2xrX3Jl
Y2FsY19yYXRlKCkgcmVwb3J0cyBhIGxvd2VyIHJhdGUgdGhhbgpjbGtfaHdfZGV0ZXJtaW5lX3Jh
dGVfbm9fcmVwYXJlbnQoKSByZXR1cm5zLgoKQmVjYXVzZSBjbGtfY29yZV9jYW5fcm91bmQoKSBp
cyBub3cgdHJ1ZSBhbmQgYmVzdF9wYXJlbnRfcmF0ZSBlcXVhbHMKcGFyZW50LT5yYXRlLCBjbGtf
Y2FsY19uZXdfcmF0ZXNfcmVxKCkgc3RvcHMgYXQgYXJtY2xrIGluc3RlYWQgb2YKcmVjdXJzaW5n
IHRvIHRoZSBwYXJlbnQuICBjbGtfcHJvcGFnYXRlX3JhdGVfY2hhbmdlKCkgdGhlbiBzZW5kcyBz
Y2FsZS11cApQUkVfUkFURV9DSEFOR0Ugbm90aWZpY2F0aW9ucyB0byBhcm1jbGsgYW5kIGl0cyBj
aGlsZHJlbi4KCkluIGNsa19jaGFuZ2VfcmF0ZSgpLCByb2NrY2hpcF9jcHVjbGtfb3BzIGhhcyBu
byBzZXRfcmF0ZSBjYWxsYmFjayBhbmQgdGhlCnBhcmVudCdzIHJhdGUgbm90aWZpZXIgbmV2ZXIg
cnVucywgc28gY2xrc2VsMCBzdGF5cyBub24temVyby4KY2xrX3JlY2FsYygpIHJlY29tcHV0ZXMg
dGhlIHVuY2hhbmdlZCBvbGRfcmF0ZSwgc28gY2xrX2NoYW5nZV9yYXRlKCkKc2tpcHMgUE9TVF9S
QVRFX0NIQU5HRSBhbmQgbmV2ZXIgc2VuZHMgQUJPUlRfUkFURV9DSEFOR0UuCgpPbiBSSzMwNjYs
IHBjbGtfaTJjMCBhbmQgcGNsa19pMmMxIHNpdCB1bmRlciBhcm1jbGssIGFuZApyazN4X2kyY19j
bGtfbm90aWZpZXJfY2IoKSByZXByb2dyYW1zIHRoZSBJMkMgZGl2aWRlciBvbiBzY2FsZS11cApQ
UkVfUkFURV9DSEFOR0Ugd2hpbGUgcmVseWluZyBvbiBBQk9SVF9SQVRFX0NIQU5HRSB0byByb2xs
IGJhY2suICBXaXRoCm5laXRoZXIgZm9sbG93LXVwIGV2ZW50LCB0aGUgSTJDIGRpdmlkZXIgc3Rh
eXMgbWlzcHJvZ3JhbW1lZC4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hp
a28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTgtY2xrLWNjZi1yYW5nZS1maXh1cHMtdjEtMC0zYzUx
NWEwNGE3ZjRAYmF5bGlicmUuY29tP3BhcnQ9NwoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1s
b2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
