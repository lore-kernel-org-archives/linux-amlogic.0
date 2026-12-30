Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3BE9606A683
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 19:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O0ecBAr8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RGcFfnOh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8H/1s7s7Y/nnk6ALdQLbRR+MxQkcEhvF88q75lkm3Nc=; b=O0ecBAr8M0wAO8MonlWlgVd5U9
	p1MhHAWcxJoW+O5wvArJ2YnTICO8NtXpFMGBJWo3A/V5kZGvz+y6hsJw3mcMHDWsexuiJ/5WVwr5p
	ljrDaQrbSgvWtQiNY445EYbXKUg4Q5S7eiZ6mJfMeypjx5ks0URDknXG/85BMDZl7Walg7YyqvBup
	xm8MP16aPuZcytto3BBmuDUH4ylVd+G9655DHEK5mNG6Y1op27xVP3q6WNJxBaSSf46rSki+SqntQ
	686NYwzjVsJ4lhJsWyD8B4VJWri1MB3cg+uEGDYXZ7zae+sgTDCmLi9mFS5cbraN4tYdfj0RriGxp
	OM+HpbjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizQK-00000006Iyc-2UKP;
	Wed, 30 Dec 2026 19:33:24 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizQI-00000006Iy1-0Smy
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 19:33:23 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so5028945e9.0
        for <linux-amlogic@lists.infradead.org>; Wed, 30 Dec 2026 11:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798659200; x=1799264000; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HxJfAIv255RRj70CtUJlLDTXSKr5FHKp59Uvlox8kJ4=;
        b=RGcFfnOhiWIf12LrKtJ9Zswc84MKhcllMMcbvpT7koWACEZlsbFjBQIfD47mGGxbmQ
         AF6A4D1BhIOTkfXsIMfx5YalCQrVcX4+XwwAh08+lGeFEA0mH2roRUdoz0vYZ5DfwdGR
         e3N/CnXaVjA04UuZIY+VCU9fmYA1UO/p8VPkWiAgWFCOsaPLL/jwhmhxVuc9ZtzWj94o
         4kc1/UDY0J1pdytyB9Q8WGCbgHlNnOPy9JbF1b9N50YtdDpuTd6/tieUoTje52hjG67Q
         vdkP5WsPMmbnLACYtZ0HiRgKw0n04n+Yr2udZUbC/fQ4kEHT3Ma9McSjjroepI3CzF9m
         ruJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659200; x=1799264000;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HxJfAIv255RRj70CtUJlLDTXSKr5FHKp59Uvlox8kJ4=;
        b=YbFXQkXpFHTNL20D4ZXJAOlka1tusuWbYOquo8r2RF8c1NMuC7tFP4Qux/hyIPW5RX
         96hSwBGiZXVGBz/KFQk9/txRJm2X6O6L5W5ccP6wgSeYVgcZfK1LVLDo3wN2hWx5sZo7
         OKBtbOW2/ho7TwMwWi/BPS0GCfuTMkCUZUcsmGz26zAsekS07F1r1LgZHKVI6Gqm6qM/
         8XuP4Gz2fift5FuBs59nP8YmbyHQTajrJ3Trrw2cDAWdYyDhB43Qp0s/82dkXR31tv4z
         2aV9Kj50q55uHbwhCVNZQOKzd9Q3NdDUmocPjKCqnhkqbk7w2zbVp6DttY2zkvfdVrZ6
         pmLQ==
X-Forwarded-Encrypted: i=1; AL+hErGYPysQouI3nTlq14YNobTsbM0fXTa72Tq2iAVBALQLpvcTqnZ+g8yogWeYomNmznEZiTiNU/ts967pX8hl@lists.infradead.org
X-Gm-Message-State: AB4q+uE6LEorGfJI7IE+vAnOGekl1jmXe4Mi2N84AWsicdTSmAGFO9ph
	CEVhJ0KYoyy05iAjqsPuzz4IrJCt3fw+g2UQekpvzGcBcNVWGwIPgzJZZu6Ou3jUd98=
X-Gm-Gg: AZFdTZd3s82pbOTRcjreJcd6Tn7edXr/T4L4juEBLA0QTTjGTwu9FIxJOQTPZXxXCUc
	WmosD6wCxdV1Ahi1zG498WBQlync91DeCGKNrqdj+PTlO4Qk3ZHZXtBWcfPYKcIZ062NUGBC0Ad
	apalKKNqI+XB7jX3HWtlXr8MMf9CQNZSqCGhxya4ly9h493zawMh6dlII1KB7MftQrFWLoDipGn
	KDuOWQGmOkf9Mia+HP08Ki1+2LtVJ2Y+7jxPmXfDYMiQn2mUHi3VJWHEluikyU4LH7hIONOWw7j
	ZIm38znKU77JJvIUc5dtV2FiSS5lNpolo50DqduOqNswP4RZK/rmGnV61oqFYnDoQwIsMAauoOC
	zAp42oq/hfFpQeGoBdbUOljEO34cTi21y6fajXfs15BywZpOOpui7szIHSoGJahn7PGqmZPu/ZC
	/DvweFTOd4IW7AUaU0rvpOtbm7HRyNPCBLlhLQcajBu3FYo8bbw/L5ygvRV06CHO1Bf4tneXx88
	tb1vyakXXx+dKgC/kO6wzPh1pgNsmGl6ANJlse8xM3Hs1N2ib6hbriaTurnj2/in0uzV+yWAxy3
	NCzWl/9DUWxp5FDoEjxz2ZiMqNx0Yee9+858B9bxp42NhxYH2y5qdX0gF9+hiKmjyx4znEd5G74
	bc2ecnRG7myCGicM=
X-Received: by 2002:a05:600c:c096:b0:4bd:c6db:18ab with SMTP id 5b1f17b1804b1-4bdcf8c0893mr359515465e9.14.1798659200360;
        Wed, 30 Dec 2026 11:33:20 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm669047495e9.2.2026.12.30.11.33.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:33:19 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 neil.armstrong@linaro.org
Subject: Re: [PATCH 3/9] clk: use __clk_set_parent() to switch parents in
 clk_change_rate()
In-Reply-To: <sashiko-outbox-278502@kernel.org>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-3-3c515a04a7f4@baylibre.com>
 <sashiko-outbox-278502@kernel.org>
Date: Wed, 30 Dec 2026 20:33:19 +0100
Message-ID: <1j4ibusgw0.fsf@starbuckisacylon.baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_113322_176341_6D8D5EA4 
X-CRM114-Status: GOOD (  20.48  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpIDE4IERlYyAyMDI2IGF0IDE5OjIxLCBzYXNoaWtvLWJvdEBrZXJuZWwub3JnIHdyb3Rl
OgoKPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBm
b3VuZCAyIHBvdGVudGlhbAo+IGlzc3VlcyB0byBjb25zaWRlcjoKPiAtIFtNZWRpdW1dIGNsazog
Y2xrX3JlcGFyZW50KCkgY29ycnVwdHMgYWN0aXZlCj4gICBobGlzdF9mb3JfZWFjaF9lbnRyeV9z
YWZlKCkgY3Vyc29yCj4gLSBbTWVkaXVtXSBjbGs6IGNsa19yZXBhcmVudCgpIHJvbGxiYWNrIGNv
cnJ1cHRzIGNsa19jaGFuZ2VfcmF0ZSgpIGhsaXN0Cj4gICB0cmF2ZXJzYWwKPiAtLQo+Cj4gY29t
bWl0IDQ4NWY2ZmQ2NDFiZDU4MmM4ZGRhZjQzNDE0MzA2OGFlZWIzMTEzNjUKPiBBdXRob3I6IEpl
cm9tZSBCcnVuZXQgPGpicnVuZXRAYmF5bGlicmUuY29tPgo+Cj4gY2xrOiB1c2UgX19jbGtfc2V0
X3BhcmVudCgpIHRvIHN3aXRjaCBwYXJlbnRzIGluIGNsa19jaGFuZ2VfcmF0ZSgpCj4KPiBUaGlz
IGNvbW1pdCByZXBsYWNlcyB0aGUgb3Blbi1jb2RlZCBwYXJlbnQgc3dpdGNoIGluIGNsa19jaGFu
Z2VfcmF0ZSgpIHdpdGgKPiBhIGNhbGwgdG8gX19jbGtfc2V0X3BhcmVudCgpLCBleHRlbmRpbmcg
X19jbGtfc2V0X3BhcmVudCgpIHRvIGNhbGwKPiBzZXRfcmF0ZV9hbmRfcGFyZW50KCkgZHVyaW5n
IHJhdGUgY2hhbmdlcyBzbyB0aGF0IGEgcmVmdXNlZCBzd2l0Y2ggcm9sbHMKPiBiYWNrIHRvIHRo
ZSBvbGQgcGFyZW50Lgo+Cj4+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2Nsay9jbGsuYyBiL2RyaXZl
cnMvY2xrL2Nsay5jCj4+IGluZGV4IGM4YWI0Nzc2MjE5NGEuLjE2Y2E1MWVhZTc1MDcgMTAwNjQ0
Cj4+IC0tLSBhL2RyaXZlcnMvY2xrL2Nsay5jCj4+ICsrKyBiL2RyaXZlcnMvY2xrL2Nsay5jCj4K
PiBbIC4uLiBdCj4KPj4gQEAgLTI0OTksMjAgKzI1MDksMTAgQEAgc3RhdGljIHZvaWQgY2xrX2No
YW5nZV9yYXRlKHN0cnVjdCBjbGtfY29yZSAqY29yZSkKPj4gIAl9Cj4+ICAKPj4gIAlpZiAoY29y
ZS0+bmV3X3BhcmVudCAmJiBjb3JlLT5uZXdfcGFyZW50ICE9IGNvcmUtPnBhcmVudCkgewo+PiAt
CQlvbGRfcGFyZW50ID0gX19jbGtfc2V0X3BhcmVudF9iZWZvcmUoY29yZSwgY29yZS0+bmV3X3Bh
cmVudCk7Cj4+IC0JCXRyYWNlX2Nsa19zZXRfcGFyZW50KGNvcmUsIGNvcmUtPm5ld19wYXJlbnQp
Owo+PiAtCj4+IC0JCWlmIChjb3JlLT5vcHMtPnNldF9yYXRlX2FuZF9wYXJlbnQpIHsKPj4gKwkJ
X19jbGtfc2V0X3BhcmVudChjb3JlLCBjb3JlLT5uZXdfcGFyZW50LCBjb3JlLT5uZXdfcGFyZW50
X2luZGV4LAo+PiArCQkJCSB0cnVlKTsKPj4gKwkJaWYgKGNvcmUtPm9wcy0+c2V0X3JhdGVfYW5k
X3BhcmVudCkKPj4gIAkJCXNraXBfc2V0X3JhdGUgPSB0cnVlOwo+PiAtCQkJY29yZS0+b3BzLT5z
ZXRfcmF0ZV9hbmRfcGFyZW50KGNvcmUtPmh3LCBjb3JlLT5uZXdfcmF0ZSwKPj4gLQkJCQkJYmVz
dF9wYXJlbnRfcmF0ZSwKPj4gLQkJCQkJY29yZS0+bmV3X3BhcmVudF9pbmRleCk7Cj4+IC0JCX0g
ZWxzZSBpZiAoY29yZS0+b3BzLT5zZXRfcGFyZW50KSB7Cj4+IC0JCQljb3JlLT5vcHMtPnNldF9w
YXJlbnQoY29yZS0+aHcsIGNvcmUtPm5ld19wYXJlbnRfaW5kZXgpOwo+PiAtCQl9Cj4+IC0KPj4g
LQkJdHJhY2VfY2xrX3NldF9wYXJlbnRfY29tcGxldGUoY29yZSwgY29yZS0+bmV3X3BhcmVudCk7
Cj4+IC0JCV9fY2xrX3NldF9wYXJlbnRfYWZ0ZXIoY29yZSwgY29yZS0+bmV3X3BhcmVudCwgb2xk
X3BhcmVudCk7Cj4+ICAJfQo+PiAgCj4+ICAJaWYgKGNvcmUtPmZsYWdzICYgQ0xLX09QU19QQVJF
TlRfRU5BQkxFKQo+Cj4gW1NldmVyaXR5OiBNZWRpdW1dCj4gQ2FuIHRoZSBlcnJvciByb2xsYmFj
ayBpbiBfX2Nsa19zZXRfcGFyZW50KCkgY29ycnVwdCBhbiBhY3RpdmUgYW5jZXN0b3IKPiBjbGtf
Y2hhbmdlX3JhdGUoKSB0cmF2ZXJzYWwgb2Ygb2xkX3BhcmVudC0+Y2hpbGRyZW4/CgpZZXMuIEkn
bGwgZml4IHRoaXMgaXMgdjIgYnV0IG5vdGUgdGhhdCBpdCBjYW4gc3RpbGwgZmFpbCBpZiBhIHBy
b3ZpZGVyCm1vdmVzIGJvdGggdGhlIGN1cnJlbnQgYW5kIHRoZSBuZXh0IGNoaWxkLCBieSBjaGFu
Z2luZyB0aGUgdG9wb2xvZ3kgb3IKdXNpbmcgdGhlIGNvbnN1bWVyIEFQSSBpbiAuc2V0X3JhdGUo
KS4gVGhpcyBpcyB3cm9uZyBhbmQgaGFzIHRvIGJlIGZpeGVkCmluIHRob3NlIGRyaXZlcnMuCgo+
Cj4gY2xrX2NoYW5nZV9yYXRlKCkgd2Fsa3MgY29yZS0+Y2hpbGRyZW4gd2l0aCBobGlzdF9mb3Jf
ZWFjaF9lbnRyeV9zYWZlKCksCj4gd2hpY2ggY2FjaGVzIHRtcCA9IGNoaWxkLT5jaGlsZF9ub2Rl
Lm5leHQgYmVmb3JlIHJlY3Vyc2luZyBpbnRvCj4gY2xrX2NoYW5nZV9yYXRlKGNoaWxkKS4gIFRo
aXMgb25seSB0b2xlcmF0ZXMgcmVtb3ZpbmcgY2hpbGQgaXRzZWxmLCBub3QKPiBtb3ZpbmcgdG1w
Lgo+Cj4gQ29uc2lkZXIgYSBieXBhc3MtbXV4IHRvcG9sb2d5IHdoZXJlIG9sZF9wYXJlbnQgaXMg
YW4gYW5jZXN0b3Igb2YKPiBuZXdfcGFyZW50IGFuZCBjb3JlIGZvbGxvd3MgbmV3X3BhcmVudCBp
biBvbGRfcGFyZW50LT5jaGlsZHJlbi4gIFdoZW4KPiBjbGtfY2hhbmdlX3JhdGUob2xkX3BhcmVu
dCkgdmlzaXRzIG5ld19wYXJlbnQsIHRtcCBwb2ludHMgdG8KPiBjb3JlLT5jaGlsZF9ub2RlIHdo
aWxlIHJlY3Vyc2lvbiByZWFjaGVzIGNsa19jaGFuZ2VfcmF0ZShjb3JlKS4KPgo+IElmIHNldF9w
YXJlbnQoKSBvciBzZXRfcmF0ZV9hbmRfcGFyZW50KCkgZmFpbHMsIF9fY2xrX3NldF9wYXJlbnQo
KSBub3cKPiByb2xscyBiYWNrIHZpYSBjbGtfcmVwYXJlbnQoY29yZSwgb2xkX3BhcmVudCkgYW5k
IGhsaXN0X2FkZF9oZWFkKCksCj4gb3ZlcndyaXRpbmcgY29yZS0+Y2hpbGRfbm9kZS5uZXh0IHdp
dGggdGhlIG9sZCBoZWFkIG9mCj4gb2xkX3BhcmVudC0+Y2hpbGRyZW4uCj4KPiBXaGVuIHJlY3Vy
c2lvbiByZXR1cm5zIHRvIGNsa19jaGFuZ2VfcmF0ZShvbGRfcGFyZW50KSwgYWR2YW5jaW5nIHRv
IHRtcAo+IHJlbG9hZHMgdGhlIG5leHQgcG9pbnRlciBmcm9tIGNvcmUtPmNoaWxkX25vZGUubmV4
dCwgc2tpcHMgY29yZSBiZWNhdXNlCj4gY29yZS0+bmV3X3BhcmVudCAhPSBvbGRfcGFyZW50LCBh
bmQgcmV3aW5kcyB0aGUgbG9vcCB0byBydW4KPiBjbGtfY2hhbmdlX3JhdGUoKSBhIHNlY29uZCB0
aW1lIG9uIGFscmVhZHktdmlzaXRlZCBzaWJsaW5ncy4KPgo+IE5vdGUgdGhhdCBvbiBhIHN1Y2Nl
c3NmdWwgc3dpdGNoIGluIHRoZSBzYW1lIHRvcG9sb2d5LCByZWxvY2F0aW5nIHRtcCBvbnRvCj4g
bmV3X3BhcmVudC0+Y2hpbGRyZW4gYWxyZWFkeSBjYXVzZXMgdGhlIGxvb3AgdG8ganVtcCBpbnRv
Cj4gbmV3X3BhcmVudC0+Y2hpbGRyZW4gYW5kIHNraXAgYW55IHJlbWFpbmluZyBzaWJsaW5ncyBh
ZnRlciBjb3JlLgo+Cj4gLS0gCj4gU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtv
LmRldi8jL3BhdGNoc2V0LzIwMjYxMjE4LWNsay1jY2YtcmFuZ2UtZml4dXBzLXYxLTAtM2M1MTVh
MDRhN2Y0QGJheWxpYnJlLmNvbT9wYXJ0PTMKPgo+IF9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCj4gbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKPiBsaW51
eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKPiBodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMKCi0tIApKZXJvbWUKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGlu
ZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
