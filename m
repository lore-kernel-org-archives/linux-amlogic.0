Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1CC5606A31A
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 11:56:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xu/13Axe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IjBXg5Jr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+mZPiDS0q5dQIVv852bbrmV/BJGFMNtBq1pcI1rBUlg=; b=xu/13Axe6nTY4lwNEdmyOiVt6n
	4Wwpq5GvZSgmKKXrtD7cuqSJMpJ1LiNdojo0xl6bxJEjMZ922C+pl9OJotkWQ2+3azSjJx+BsT1KY
	lizg6jVbB92Fu0dckGgjcdMmSifmAXpu8LWu3FUroNDXkrX3BFdKkteAX6bH0d8h0wxKUgAsFlk0R
	UOANvX0SnMdQR2418B15k8lbG87ezigT97lWwsVlD1o1hzJGWs2gggOnHiR0R8YoPvTJ88fNzMKPG
	0O5V3O6xDPTOOCUwVLnUNJmxz2okFqNahXYoMRrSlpjzLwBSP1A9UEtZcXprHGEhqscVCHKLSzE6m
	nQ2YqttA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiwg-0000000BNkb-32GQ;
	Wed, 02 Dec 2026 11:56:22 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiwe-0000000BNjC-0b2g
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 11:56:21 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so11623068f8f.1
        for <linux-amlogic@lists.infradead.org>; Wed, 02 Dec 2026 03:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796212578; x=1796817378; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zqETSvvmnrsuG31bE9S0dWI0ggvAkouCYp46LiyBNss=;
        b=IjBXg5Jrv6cELT3DrhFtP496TQoVHLzlnMTeZolGvExBwv7DOLf8M57XS2+6Rn7kNW
         hxKIoyxYmAK7CpvMCJNzIEKCqMVd1a0Hv9DofAekD2p6YPVV5T538XB00QENsUSFbHSq
         vSYKkSrCyfE0rnu3AhXkIm/HcAQJj+eAhKqvx50evLdog4VzLum07meBBW3d/YT67632
         dvdtRXqdJb0CrJ4e9YeLuU79CUikcnxUaGzFh22UQJxhOv0gruNYUInIKSU7DXK5lBpz
         J33INW4aU01GOixBJxM4Xl0CGW8/t2pjDrL4Z3oEQ4rmPE7r8iAIFripWy6mvQi3ADMg
         8IVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212578; x=1796817378;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zqETSvvmnrsuG31bE9S0dWI0ggvAkouCYp46LiyBNss=;
        b=unlrcJqfK5i6ubq0Jpgy3z42EH/BcBt7jBqnV7veKXTOZAPaMtjm6IGXG+L26Mc9n6
         yWrAPmlShGymIh+ZxUaJDm5uo78dmALKI66NiiE0NlMr9kKzVjk6uu0WqCsyEhA0fBZe
         sEXqvSzpqghu7mC6B7EPWY/VlxfvIXvNYJQDmVT/Vtwv/LtCkMT0idISj22mMJmKRC0s
         yVQwbPrP8wAUXM+/N6rRqpnlYmlpyqAP6+n92FrLeiBdHUy1iFWssZrfkXsfDgCOcV5z
         db71Tr1yrhGSYQwfhXzmZgAdwI/hfDtUbDRnZq1OLazfZkc6HPjcRXH4TRA1orvLPgqo
         sIag==
X-Forwarded-Encrypted: i=1; AL+hErHWCtAlKBTEd7pvtSDaazJOuGPfdedADLya5a2svQ6BwQfvE/g1glyA7BjF3+W2N66B1UhCJ8FTlFB4Av3e@lists.infradead.org
X-Gm-Message-State: APuU4Z9pD14D0uKesrNO7CB0AWxs8q+RO5pUNYPiEpZJwYB13YJ7v+Rx
	gV37o3g/+Jb/TPDATzDcJ3Op/gHtAlpYmW6uTXB/EQCEyg3Hf8MKDsaGP3fIFS/BWQ4=
X-Gm-Gg: AZFdTZdBX5TGqgwoWqtKRnDAPS/2ZWdTJyY2rfrOneG7XnUP4vh586iBBjQXkvCZM2p
	zuVk9hPPF7XRRLUeAudJhnxz3zOzJjpW/yhb0+35kxv3DwQkVuiSM1tS7ToX3GD3F3V505nEius
	6Rhc3ebbx3Jf5rE28AT7Pw96OIn+xyWW06CEGdBUIMD0EZXGeo2VNP27i8kdyFzHrcmKuMf0RtO
	B6R4XNSqOnj1He2QDXMrFXIeGqtZVNv2C+eU/xb1LcTheqOt4suoUuq5SVPn3y5YWjy29XfWSTt
	phtLlgkdJCeXMkiG9/K9p144dEk//waCQDJ+lbrsYmxsMo6Ab5gJXhN2n8deQJljUVXUUghEX0J
	TT6VCixhQLnzzQvqeofU5MKKspv3KN13mtwN6cv5QHkWSYWqwwHmZ9bpyOJ4gCexe4PMdf4Bw4B
	aI6FuJX8vSzH2xNNWou6yBpxrhlKC/DDOjDJJHrcclG0do9p2DBoZBhA1Enmb+tuEz3gD13Cu5H
	5pGCq6GYhirLiNAApyc2z3flsfbwI3Le9EL/4/zYU2CkcXbmCeN7BM8YLyceAI8O74Hh+IhUnsy
	zeX+pGK6DV0jILTOx07uifINnpBjIe0UwDppACD8Rk8PJfA6aeSFMHFRTADIifgc0AYg+fO9U9K
	qU/YCIg==
X-Received: by 2002:a05:600c:4e4c:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bb88938d2dmr745191865e9.32.1796212578075;
        Wed, 02 Dec 2026 03:56:18 -0800 (PST)
Received: from ?IPV6:2a01:e0a:e50:3860::642d:5bda? ([2a01:e0a:e50:3860::642d:5bda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9066f6e6sm566427185e9.3.2026.12.02.03.56.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:56:17 -0800 (PST)
Message-ID: <e1a5fd7a-0fef-49ad-b74e-c5b721c9149d@baylibre.com>
Date: Wed, 2 Dec 2026 12:56:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/8] drm/meson: parameterize the G12A OSD color matrix
 setup
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
 <20261130-meson-g12a-osd2-v1-4-aa982300c20e@baylibre.com>
 <b43c8837-66db-4ef0-88b3-5407740bb77c@linaro.org>
Content-Language: fr
From: Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <b43c8837-66db-4ef0-88b3-5407740bb77c@linaro.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_035620_207364_546B2C20 
X-CRM114-Status: GOOD (  13.65  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TGUgMDEvMTIvMjAyNiDDoCAwOToyOCwgTmVpbCBBcm1zdHJvbmcgYSDDqWNyaXTCoDoKPiBPbiAx
MS8zMC8yNiAyMjo1NywgR3VpbGxhdW1lIExhIFJvcXVlIHdyb3RlOgo+PiBUaGUgT1NEIHdyYXAg
bWF0cmljZXMgaGF2ZSB0aGUgc2FtZSByZWdpc3RlciBsYXlvdXQgYXQgZGlmZmVyZW50IGJhc2Vz
Lgo+PiBTZWxlY3QgdGhlIGJhc2UgYnkgT1NEIGluZGV4IHNvIGJvdGggUkdCIHBsYW5lcyBjYW4g
c2hhcmUgdGhlIENTQyBzZXR1cC4KPj4KPj4gU2lnbmVkLW9mZi1ieTogR3VpbGxhdW1lIExhIFJv
cXVlIDxnbGFyb3F1ZUBiYXlsaWJyZS5jb20+Cj4+IC0tLQo+PiDCoCBkcml2ZXJzL2dwdS9kcm0v
bWVzb24vbWVzb25fdml1LmMgfCAzMiAKPj4gKysrKysrKysrKysrKysrKy0tLS0tLS0tLS0tLS0t
LS0KPj4gwqAgMSBmaWxlIGNoYW5nZWQsIDE2IGluc2VydGlvbnMoKyksIDE2IGRlbGV0aW9ucygt
KQo+Pgo+PiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL21lc29uL21lc29uX3ZpdS5jIAo+
PiBiL2RyaXZlcnMvZ3B1L2RybS9tZXNvbi9tZXNvbl92aXUuYwo+PiBpbmRleCAyNzE2ZDk3MGZl
OGMuLmViNmE2ZjQ0Y2IyZCAxMDA2NDQKPj4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL21lc29uL21l
c29uX3ZpdS5jCj4+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9tZXNvbi9tZXNvbl92aXUuYwo+PiBA
QCAtNzgsMzIgKzc4LDMzIEBAIHN0YXRpYyBpbnQgZW90Zl9ieXBhc3NfY29lZmZbRU9URl9DT0VG
Rl9TSVpFXSA9IHsKPj4gwqDCoMKgwqDCoCBFT1RGX0NPRUZGX1JJR0hUU0hJRlQgLyogcmlnaHQg
c2hpZnQgKi8KPj4gwqAgfTsKPj4gwqAgLXN0YXRpYyB2b2lkIG1lc29uX3ZpdV9zZXRfZzEyYV9v
c2QxX21hdHJpeChzdHJ1Y3QgbWVzb25fZHJtICpwcml2LAo+PiAtwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgaW50ICptLCBib29sIGNzY19vbikKPj4gK3N0YXRp
YyB2b2lkIG1lc29uX3ZpdV9zZXRfZzEyYV9vc2RfbWF0cml4KHN0cnVjdCBtZXNvbl9kcm0gKnBy
aXYsCj4+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgdW5zaWdu
ZWQgaW50IGluZGV4LCBpbnQgKm0pCj4+IMKgIHsKPj4gLcKgwqDCoCAvKiBWUFAgV1JBUCBPU0Qx
IG1hdHJpeCAqLwo+PiArwqDCoMKgIHUzMiBvZmZzZXQgPSBpbmRleCAqIChWUFBfV1JBUF9PU0Qy
X01BVFJJWF9DT0VGMDBfMDEgLQo+PiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oCBWUFBfV1JBUF9PU0QxX01BVFJJWF9DT0VGMDBfMDEpOwo+Cj4gWW91IGNhbiBzaW1wbGlmeSBh
czoKPgo+IG9mZnNldCA9IGluZGV4ID8gVlBQX1dSQVBfT1NEMl9NQVRSSVhfQ09FRjAwXzAxIC0g
Cj4gVlBQX1dSQVBfT1NEMl9NQVRSSVhfQ09FRjAwXzAxIDogMDsKPgo+IE9yIGRlZmluZToKPiAj
ZGVmaW5lIFZQUF9XUkFQX09TRDJfTUFUUklYX09GRlNFVCAoVlBQX1dSQVBfT1NEMl9NQVRSSVhf
Q09FRjAwXzAxIC0gCj4gVlBQX1dSQVBfT1NEMl9NQVRSSVhfQ09FRjAwXzAxKQo+Cj4gYW5kOgo+
IG9mZnNldCA9IGluZGV4ID8gVlBQX1dSQVBfT1NEMl9NQVRSSVhfT0ZGU0VUIDogMDsKCnlvdSdy
ZSByaWdodCBpJ2xsIGZpeCBpdCAuCgo+Cj4+IMKgwqDCoMKgwqAgd3JpdGVsKCgobVswXSAmIDB4
ZmZmKSA8PCAxNikgfCAobVsxXSAmIDB4ZmZmKSwKPj4gLcKgwqDCoMKgwqDCoMKgIHByaXYtPmlv
X2Jhc2UgKyBfUkVHKFZQUF9XUkFQX09TRDFfTUFUUklYX1BSRV9PRkZTRVQwXzEpKTsKPj4gK8Kg
wqDCoMKgwqDCoMKgIHByaXYtPmlvX2Jhc2UgKyBfUkVHKFZQUF9XUkFQX09TRDFfTUFUUklYX1BS
RV9PRkZTRVQwXzEgKyAKPj4gb2Zmc2V0KSk7Cj4+IMKgwqDCoMKgwqAgd3JpdGVsKG1bMl0gJiAw
eGZmZiwKPj4gLcKgwqDCoMKgwqDCoMKgIHByaXYtPmlvX2Jhc2UgKyBfUkVHKFZQUF9XUkFQX09T
RDFfTUFUUklYX1BSRV9PRkZTRVQyKSk7Cj4+ICvCoMKgwqDCoMKgwqDCoCBwcml2LT5pb19iYXNl
ICsgX1JFRyhWUFBfV1JBUF9PU0QxX01BVFJJWF9QUkVfT0ZGU0VUMiArIAo+PiBvZmZzZXQpKTsK
Pj4gwqDCoMKgwqDCoCB3cml0ZWwoKChtWzNdICYgMHgxZmZmKSA8PCAxNikgfCAobVs0XSAmIDB4
MWZmZiksCj4+IC3CoMKgwqDCoMKgwqDCoCBwcml2LT5pb19iYXNlICsgX1JFRyhWUFBfV1JBUF9P
U0QxX01BVFJJWF9DT0VGMDBfMDEpKTsKPj4gK8KgwqDCoMKgwqDCoMKgIHByaXYtPmlvX2Jhc2Ug
KyBfUkVHKFZQUF9XUkFQX09TRDFfTUFUUklYX0NPRUYwMF8wMSArIG9mZnNldCkpOwo+PiDCoMKg
wqDCoMKgIHdyaXRlbCgoKG1bNV0gJiAweDFmZmYpIDw8IDE2KSB8IChtWzZdICYgMHgxZmZmKSwK
Pj4gLcKgwqDCoMKgwqDCoMKgIHByaXYtPmlvX2Jhc2UgKyBfUkVHKFZQUF9XUkFQX09TRDFfTUFU
UklYX0NPRUYwMl8xMCkpOwo+PiArwqDCoMKgwqDCoMKgwqAgcHJpdi0+aW9fYmFzZSArIF9SRUco
VlBQX1dSQVBfT1NEMV9NQVRSSVhfQ09FRjAyXzEwICsgb2Zmc2V0KSk7Cj4+IMKgwqDCoMKgwqAg
d3JpdGVsKCgobVs3XSAmIDB4MWZmZikgPDwgMTYpIHwgKG1bOF0gJiAweDFmZmYpLAo+PiAtwqDC
oMKgwqDCoMKgwqAgcHJpdi0+aW9fYmFzZSArIF9SRUcoVlBQX1dSQVBfT1NEMV9NQVRSSVhfQ09F
RjExXzEyKSk7Cj4+ICvCoMKgwqDCoMKgwqDCoCBwcml2LT5pb19iYXNlICsgX1JFRyhWUFBfV1JB
UF9PU0QxX01BVFJJWF9DT0VGMTFfMTIgKyBvZmZzZXQpKTsKPj4gwqDCoMKgwqDCoCB3cml0ZWwo
KChtWzldICYgMHgxZmZmKSA8PCAxNikgfCAobVsxMF0gJiAweDFmZmYpLAo+PiAtwqDCoMKgwqDC
oMKgwqAgcHJpdi0+aW9fYmFzZSArIF9SRUcoVlBQX1dSQVBfT1NEMV9NQVRSSVhfQ09FRjIwXzIx
KSk7Cj4+ICvCoMKgwqDCoMKgwqDCoCBwcml2LT5pb19iYXNlICsgX1JFRyhWUFBfV1JBUF9PU0Qx
X01BVFJJWF9DT0VGMjBfMjEgKyBvZmZzZXQpKTsKPj4gwqDCoMKgwqDCoCB3cml0ZWwoKG1bMTFd
ICYgMHgxZmZmKSwKPj4gLcKgwqDCoMKgwqDCoMKgIHByaXYtPmlvX2Jhc2UgKyBfUkVHKFZQUF9X
UkFQX09TRDFfTUFUUklYX0NPRUYyMikpOwo+PiArwqDCoMKgwqDCoMKgwqAgcHJpdi0+aW9fYmFz
ZSArwqDCoMKgIF9SRUcoVlBQX1dSQVBfT1NEMV9NQVRSSVhfQ09FRjIyICsgb2Zmc2V0KSk7Cj4+
IMKgIMKgwqDCoMKgwqAgd3JpdGVsKCgobVsxOF0gJiAweGZmZikgPDwgMTYpIHwgKG1bMTldICYg
MHhmZmYpLAo+PiAtwqDCoMKgwqDCoMKgwqAgcHJpdi0+aW9fYmFzZSArIF9SRUcoVlBQX1dSQVBf
T1NEMV9NQVRSSVhfT0ZGU0VUMF8xKSk7Cj4+ICvCoMKgwqDCoMKgwqDCoCBwcml2LT5pb19iYXNl
ICsgX1JFRyhWUFBfV1JBUF9PU0QxX01BVFJJWF9PRkZTRVQwXzEgKyBvZmZzZXQpKTsKPj4gwqDC
oMKgwqDCoCB3cml0ZWwobVsyMF0gJiAweGZmZiwKPj4gLcKgwqDCoMKgwqDCoMKgIHByaXYtPmlv
X2Jhc2UgKyBfUkVHKFZQUF9XUkFQX09TRDFfTUFUUklYX09GRlNFVDIpKTsKPj4gK8KgwqDCoMKg
wqDCoMKgIHByaXYtPmlvX2Jhc2UgKyBfUkVHKFZQUF9XUkFQX09TRDFfTUFUUklYX09GRlNFVDIg
KyBvZmZzZXQpKTsKPj4gwqAgLcKgwqDCoCB3cml0ZWxfYml0c19yZWxheGVkKEJJVCgwKSwgY3Nj
X29uID8gQklUKDApIDogMCwKPj4gLcKgwqDCoMKgwqDCoMKgIHByaXYtPmlvX2Jhc2UgKyBfUkVH
KFZQUF9XUkFQX09TRDFfTUFUUklYX0VOX0NUUkwpKTsKPj4gK8KgwqDCoCB3cml0ZWxfYml0c19y
ZWxheGVkKEJJVCgwKSwgQklUKDApLAo+PiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
IHByaXYtPmlvX2Jhc2UgKyBfUkVHKFZQUF9XUkFQX09TRDFfTUFUUklYX0VOX0NUUkwgKyAKPj4g
b2Zmc2V0KSk7Cj4+IMKgIH0KPj4gwqAgwqAgc3RhdGljIHZvaWQgbWVzb25fdml1X3NldF9vc2Rf
bWF0cml4KHN0cnVjdCBtZXNvbl9kcm0gKnByaXYsCj4+IEBAIC00MjYsOCArNDI3LDcgQEAgdm9p
ZCBtZXNvbl92aXVfaW5pdChzdHJ1Y3QgbWVzb25fZHJtICpwcml2KQo+PiDCoMKgwqDCoMKgwqDC
oMKgwqAgbWVzb25fdnB1X2lzX2NvbXBhdGlibGUocHJpdiwgVlBVX0NPTVBBVElCTEVfR1hMKSkK
Pj4gwqDCoMKgwqDCoMKgwqDCoMKgIG1lc29uX3ZpdV9sb2FkX21hdHJpeChwcml2KTsKPj4gwqDC
oMKgwqDCoCBlbHNlIGlmIChtZXNvbl92cHVfaXNfY29tcGF0aWJsZShwcml2LCBWUFVfQ09NUEFU
SUJMRV9HMTJBKSkgewo+PiAtwqDCoMKgwqDCoMKgwqAgbWVzb25fdml1X3NldF9nMTJhX29zZDFf
bWF0cml4KHByaXYsIFJHQjcwOV90b19ZVVY3MDlsX2NvZWZmLAo+PiAtwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB0cnVlKTsKPj4gK8KgwqDCoMKg
wqDCoMKgIG1lc29uX3ZpdV9zZXRfZzEyYV9vc2RfbWF0cml4KHByaXYsIDAsIAo+PiBSR0I3MDlf
dG9fWVVWNzA5bF9jb2VmZik7Cj4+IMKgwqDCoMKgwqDCoMKgwqDCoCAvKiBmaXggZ3JlZW4vcGlu
ayBjb2xvciBkaXN0b3J0aW9uIGZyb20gdmVuZG9yIHUtYm9vdCAqLwo+PiDCoMKgwqDCoMKgwqDC
oMKgwqAgd3JpdGVsX2JpdHNfcmVsYXhlZChPU0QxX0hEUjJfQ1RSTF9SRUdfT05MWV9NQVQgfAo+
PiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIE9TRDFfSERSMl9DVFJMX1ZESU4w
X0hEUjJfVE9QX0VOLCAwLAo+Pgo+Cj4gT3RoZXJ3aXNlOgo+IFJldmlld2VkLWJ5OiBOZWlsIEFy
bXN0cm9uZyA8bmVpbC5hcm1zdHJvbmdAbGluYXJvLm9yZz4KPgo+IFRoYW5rcywKPiBOZWlsCgpU
aGFua3MgZm9yIHJldmlldwpHdWlsbGF1bWUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxv
Z2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
