Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8281606A330
	for <linux-amlogic@archiver.kernel.org>; Tue,  8 Dec 2026 17:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CDwy7Fxe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Ul9EsGc+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aaFqnaCeW2Z/v28xKeLx1N62fJNaziinLK7Fd5L4zqg=; b=CDwy7FxeGBej4el8Tz8suz2xxg
	mc0j2VWPe6ys921Yu34IXAapBPBQfQpH8C4nu8KsvO7w8TRahVI6NvGmguf7RUdGzhGof/JPagClu
	/raeLU+VOyNIlkykJPgtCShDSwguX+Rv/pOYCz/4SvyjN0Kd2lF6jMqA0SaZOAiYUrS6ThLYtY+TM
	pxZ7a8J5pfxwuOXxAYoty8Q2jBiyGteWHAuwYDut7LD72A7torPKE4gJBT/gkEy9qSYLOF/+x2dgj
	rnkULsx4s89zYx7Set10gGgTjrkuBsOdG5q4kJkdTX3PvwJZgoE7a+93hHvQdZSRCrcOztp9LvXFl
	i64HA4wQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazFW-00000009s06-3Kky;
	Tue, 08 Dec 2026 17:45:14 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazFP-00000009ry8-3m07
	for linux-amlogic@lists.infradead.org;
	Tue, 08 Dec 2026 17:45:09 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so71797f8f.3
        for <linux-amlogic@lists.infradead.org>; Tue, 08 Dec 2026 09:45:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796751901; x=1797356701; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MzO4joZBNVrfePju3qBgJOaASGbrGjQKerXmcyL57qU=;
        b=Ul9EsGc+IPzRw1+4M8bqhpuyrzPhYjOfbxWjZjtNw886+oljXpGpODdi9/VeFNEnxA
         mlIjTFiihOXnp1j/J0VXf3UDI1y3Hjnc6BkTLK/wbgevezBUsYRRup9sLbfk5n6Q+s4q
         s0eEdomSLdxQZMpQIqPDUJmtG/HwxaEYt9U/zaAMiRoLhL5KIpmaojGnKb6sMbNUzXc7
         3s2dtr7es5kLB/DrrKZ4u5+UsPmiCNz5M+K2CqHrWTN5YPHCAYB/VQwOog0qjTOBoDa2
         PHFNqmLkdzKe3ApajA9zHRyx5+grT/TtXu15FbOU7R8bxstcL5wugfbWORW6jwICOTJ1
         QoEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751901; x=1797356701;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MzO4joZBNVrfePju3qBgJOaASGbrGjQKerXmcyL57qU=;
        b=cR1gyKkTxHAFWbrYhhWGT6h2KHJW/iVy/b6UGyL1Us4NCvx/MenbpV03SxSYLuU4jo
         i+6LgfjS6y3ZuYsJYBzllpjpF+ctY0AQwRBaQ+lfWrzOFrmYSTF0SB3KGWV3DgWzy4Cq
         U1UJeo37UmrlqMnmGfL3rOWZ0TkeheOxWIxxM0h0D2X5tXb0oyFXZ02Xez92s439x/9I
         SZUBaoldcr4UKoiQ5NE42fJE4hqIq6rKQ7ybgzFosYt06wfB3MeoAagT1mRioLhWXZ6U
         sGh7b5yu9jEU5nP+fXLcpCNhOKOt450iLECUKIsxwkw9qFTnmYShir7bq+Lirfqg8OK5
         j6Zg==
X-Forwarded-Encrypted: i=1; AL+hErGR+k8hYAODkH1Ukopmor4HShw8lZdzXfWMNcCE3lNnZD70imbFn3DYIetueH/LUZWZp6RRWzEY0TgeBPgk@lists.infradead.org
X-Gm-Message-State: AB4q+uEwAxblbiVhQUGkeujYICeY27iiGkBVX0lcabmyzniGpzwAuSHE
	NM23zqLNOdOIhlfS/dwUqUgGELBCGIVXTvCAIz1zQ/gwBUmCdvcvR5h9afOTYFVjM9A=
X-Gm-Gg: AZFdTZel9suN0pUF8b8m/1ju2yWEQ1NxPGCR/xaVHmEfU0oL/n6nHIicV/glSM86GVj
	dAU0iOHPQwB324Hmkjq4mcTsb9DLI48D6UKHvKhQIF5yend3xkqWQPpjQZWVEi1WW8HaWsWgiVp
	4rCJboX0Uar77qifpxQdpIfy23Rmvb1mx3nxF10c53liB/Kki4WxgVQUXvAmQT3dPZiY87uBGJ6
	cHKGqnh3KJc/AacnkI18PORgg1KGq/vHWLI6LJDiNqO4pZ6fM8e4iWn5DfhyquA8pZTCwtbsl0C
	ZFBtnqEWzQjjKIMjePT5HysWqm8HUkAVXoXOxrzWnf9kO7UPpoKhfjaqqyNHFoxUw1h/OsxABSN
	Vgxt5CsGd4CFA/ZWFxDO9xAx4jRjrSWCW9knez/6PhqihRwihDYnY5u5SKIVqSdmZTWJEn1DaKm
	qkX8oPXsDSIl5HPmk8NkM687EfM3lfgHUpUR9jdjLl05Ukv5n9ZILlz1XkTutCtDzxwrLhtKANE
	AYqwDoD4fRSSVDNKufb0bW7ZVmo5dDuTR6EI/X9Rcim+LOlmbGICQo/03ZeGuobRlLP9y5rqaPl
	0xIj+cCyzfzDeoad0MPUrzyNt58gRzviLxY1nODB70XNCevtEX3NJs/0Z3p7PbM25sPsdGtoqT7
	XMF/2KA==
X-Received: by 2002:a05:6000:2304:b0:4a7:518f:bebc with SMTP id ffacd0b85a97d-4e04940b60cmr137705f8f.25.1796751901428;
        Tue, 08 Dec 2026 09:45:01 -0800 (PST)
Received: from ?IPV6:2a01:e0a:e50:3860::642d:5bda? ([2a01:e0a:e50:3860::642d:5bda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca73ffsm506549f8f.7.2026.12.08.09.45.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 09:45:01 -0800 (PST)
Message-ID: <c048b835-83d5-44db-be18-16910caf7c1c@baylibre.com>
Date: Tue, 8 Dec 2026 18:45:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 01/11] drm/meson: honor framebuffer offsets for the
 primary plane
To: Neil Armstrong <neil.armstrong@linaro.org>,
 sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
 <20261207-meson-g12a-osd2-v5-1-b51b88720aa7@baylibre.com>
 <sashiko-outbox-254617@kernel.org>
 <f316cd1b-8968-4a92-ae7f-0c7880d8b4ff@linaro.org>
Content-Language: fr
From: Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <f316cd1b-8968-4a92-ae7f-0c7880d8b4ff@linaro.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_094503_957325_5EBA9D73 
X-CRM114-Status: GOOD (  10.57  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TGUgMDgvMTIvMjAyNiDDoCAxNzoyOCwgbmVpbC5hcm1zdHJvbmdAbGluYXJvLm9yZyBhIMOpY3Jp
dMKgOgo+IE9uIDEyLzcvMjYgMTg6MzIsIHNhc2hpa28tYm90QGtlcm5lbC5vcmcgd3JvdGU6Cj4+
IFRoYW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkgcmV2aWV3IGZvdW5k
IDEgcG90ZW50aWFsCj4+IGlzc3VlIHRvIGNvbnNpZGVyOgo+PiAtIFtMb3ddIGRybS9tZXNvbjog
dW5kb2N1bWVudGVkIGNvcmUgZHJtX2dlbV9mYl9wcmVwYXJlKCkgQVBJIGJ1bmRsZWQgaW4KPj4g
wqDCoCBkcml2ZXIgZml4Cj4+IC0tIAo+Pgo+PiBjb21taXQgZDBjMzUxMzI2YWUxMmM3YjhkYTMz
M2Q1YmIwOWIxY2MyM2FlNDM4ZAo+PiBBdXRob3I6IEd1aWxsYXVtZSBMYSBSb3F1ZSA8Z2xhcm9x
dWVAYmF5bGlicmUuY29tPgo+Pgo+PiBkcm0vbWVzb246IGhvbm9yIGZyYW1lYnVmZmVyIG9mZnNl
dHMgZm9yIHRoZSBwcmltYXJ5IHBsYW5lCj4+Cj4+IFRoaXMgY29tbWl0IGFkZHMgZnJhbWVidWZm
ZXIgb2Zmc2V0IGhhbmRsaW5nIGFuZCBhbGlnbm1lbnQgY2hlY2tzIGZvciAKPj4gdGhlCj4+IE1l
c29uIHByaW1hcnkgcGxhbmUsIHZhbGlkYXRlcyBBRkJDIGJ1ZmZlciBib3VuZHMgYmVmb3JlIHJl
Z2lzdGVyaW5nIHRoZQo+PiBmcmFtZWJ1ZmZlciwgYW5kIHByb2dyYW1zIHRoZSBzdXBlcmJsb2Nr
LWFsaWduZWQgaGVpZ2h0IG9uIEcxMkEuCj4+Cj4+PiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUv
ZHJtL2RybV9nZW1fZnJhbWVidWZmZXJfaGVscGVyLmMgCj4+PiBiL2RyaXZlcnMvZ3B1L2RybS9k
cm1fZ2VtX2ZyYW1lYnVmZmVyX2hlbHBlci5jCj4+PiBpbmRleCA4ODgwOGU5NzJjYzE1Li40NDY4
ZGUzYTk0NjA0IDEwMDY0NAo+Pj4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2RybV9nZW1fZnJhbWVi
dWZmZXJfaGVscGVyLmMKPj4+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9kcm1fZ2VtX2ZyYW1lYnVm
ZmVyX2hlbHBlci5jCj4+Cj4+IFsgLi4uIF0KPj4KPj4+IC1pbnQgZHJtX2dlbV9mYl9pbml0X3dp
dGhfZnVuY3Moc3RydWN0IGRybV9kZXZpY2UgKmRldiwKPj4+IC3CoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqAgc3RydWN0IGRybV9mcmFtZWJ1ZmZlciAqZmIsCj4+PiAtwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHN0cnVjdCBkcm1fZmlsZSAqZmlsZSwKPj4+
IC3CoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgY29uc3Qgc3RydWN0IGRybV9m
b3JtYXRfaW5mbyAqaW5mbywKPj4+IC3CoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqAgY29uc3Qgc3RydWN0IGRybV9tb2RlX2ZiX2NtZDIgKm1vZGVfY21kLAo+Pj4gLcKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBjb25zdCBzdHJ1Y3QgZHJtX2ZyYW1lYnVmZmVy
X2Z1bmNzICpmdW5jcykKPj4+ICtpbnQgZHJtX2dlbV9mYl9wcmVwYXJlKHN0cnVjdCBkcm1fZGV2
aWNlICpkZXYsIHN0cnVjdCAKPj4+IGRybV9mcmFtZWJ1ZmZlciAqZmIsCj4+PiArwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoCBzdHJ1Y3QgZHJtX2ZpbGUgKmZpbGUsIGNvbnN0IHN0cnVjdCBk
cm1fZm9ybWF0X2luZm8gCj4+PiAqaW5mbywKPj4+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgIGNvbnN0IHN0cnVjdCBkcm1fbW9kZV9mYl9jbWQyICptb2RlX2NtZCkKPj4KPj4gWyAuLi4g
XQo+Pgo+Pj4gK0VYUE9SVF9TWU1CT0xfR1BMKGRybV9nZW1fZmJfcHJlcGFyZSk7Cj4+Cj4+IFtT
ZXZlcml0eTogTG93XQo+PiBTaG91bGQgdGhlIERSTSBjb3JlIGhlbHBlciBjaGFuZ2VzIGJlIHNw
bGl0IGludG8gYSBzZXBhcmF0ZSBwcmVyZXF1aXNpdGUKPj4gY29tbWl0Pwo+Pgo+PiBUaGlzIHBh
dGNoIGlzIHRpdGxlZCBhcyBhIGRybS9tZXNvbiBmaXggd2l0aCBGaXhlczogYmJiZTc3NWVjNWI1
IAo+PiAoImRybTogQWRkCj4+IHN1cHBvcnQgZm9yIEFtbG9naWMgTWVzb24gR3JhcGhpYyBDb250
cm9sbGVyIiksIHlldCBpdCBleHBvcnRzIHRoZSBuZXcKPj4gZHJtX2dlbV9mYl9wcmVwYXJlKCkg
aGVscGVyIGFuZCBjaGFuZ2VzIGRybV9nZW1fZmJfYWZiY19pbml0KCkgCj4+IHByZWNvbmRpdGlv
bnMKPj4gd2l0aG91dCBtZW50aW9uaW5nIGVpdGhlciBpbiB0aGUgY2hhbmdlbG9nLgo+Pgo+PiBC
dW5kbGluZyBhIG5ldyBleHBvcnRlZCBEUk0gY29yZSBBUEkgaW50byBhIGRyaXZlciBmaXggcmVk
dWNlcyBjb3JlIAo+PiByZXZpZXcKPj4gdmlzaWJpbGl0eSBhbmQgY29tcGxpY2F0ZXMgc3RhYmxl
IGJhY2twb3J0cy4KPj4KPj4gQWxzbywgbWVzb25fZmJfY3JlYXRlKCkgY2hlY2tzIGFmYmMtPm9m
ZnNldCArIGFmYmMtPmFmYmNfc2l6ZSBsb2NhbGx5IAo+PiByYXRoZXIKPj4gdGhhbiBoYW5kbGlu
ZyBhZmJjX2ZiLT5vZmZzZXQgaW4gZHJtX2dlbV9mYl9hZmJjX2luaXQoKS7CoCBBIHByZXJlcXVp
c2l0ZQo+PiBkcm0vZ2VtLWZiLWhlbHBlciBjb21taXQgY291bGQgYWRkIGRybV9nZW1fZmJfcHJl
cGFyZSgpIGFuZCB0aGF0IAo+PiBvZmZzZXQgY2hlY2ssCj4+IGtlZXBpbmcgdGhlIGRybS9tZXNv
biBmaXggc2VsZi1jb250YWluZWQuCj4+Cj4KPiBTZW5kIGEgZm9sbG93dXAgcGF0Y2hzZXQgaW50
cm9kdWNpbmcgYSBjb21tb24gaGVscGVyLgoKaSBhbHJlYWR5IHdvcmsgb24gYSBuZXcgcGF0Y2hz
ZXQgdG8gZml4IGxhc3Qgc2FzaGlrbyByZXZpZXcKCkd1aWxsYXVtZQoKPgo+IE5laWwKCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dp
YyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
