Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44416606A334
	for <linux-amlogic@archiver.kernel.org>; Tue, 22 Dec 2026 20:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3jl1h5uE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kbx1tot1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6fujHYzjLt/fEthEUtjxuOaLcS9VqdunLOBGcVVStag=; b=3jl1h5uExnCVKXCfqGKGEZV0bV
	AbCQz0eQK65+znniYaa7MAUTDYrVPVUSO3y4fMkH+ddMxOJO4ytTycfnRduz0HFtgNgr5DBSFIfOs
	D56gK2ZIJ2lXGYWvlvSlH5B+xKgJG7GyPVaCqGyDNMZoh6yNcMhcJKRtmwbcpOs2nzET6oM97Y9a4
	lVI9UQ7lIy/3edAV6M9+PQWz7fgHArml/QFl/XHf7IubQ+SdVNDiVxL8R/dgzoUJWrjz3AjW666cF
	GRgHx4qzXjtiD8FWmcOdegVZ66fVw2ZMgXXPJVJlbd1xRE1sBzWbTOFNK5svIeUd+UGWEUSZ+3Od9
	glufVpJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6KL-0000000BSUW-2R9k;
	Tue, 22 Dec 2026 20:19:17 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6KK-0000000BSUQ-3VjL
	for linux-amlogic@lists.infradead.org;
	Tue, 22 Dec 2026 20:19:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 109726022E;
	Tue, 22 Dec 2026 20:19:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 956111F000DA;
	Tue, 22 Dec 2026 20:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797970755;
	bh=RWJb8CXeokg7+UQLMs2aZl59Zwm85R6WdlOu2Oor5gk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Kbx1tot1mzxMvX0rQpxu0To+hVJemOyxa44qc29okW2Ls/vEjIvaIC2PpMNwr6xSF
	 Xc8Mt3+J0ztO9EkAdcM/wg0cRgEW4rren8Si8Ht461g6aAVuM/LvJptiQxGXA3pjd0
	 qpueFyZ8AfHjXqpBfn+Zf3exwBxtj9QPFvMCAhm3TM2KZaLwU2+tNUcKiBR//sUdER
	 9Lslsmz2fwAG2sHcgmS4GZweyl/kDijanHU81TY4YA1qLGIjQiBbUaKblGeXraslNf
	 CNJLYj+xFZbGmmStZMU3eCxbBOE7fP9w7nitxv0HbNAAJg9zPAV4qqIf456bdF2f6t
	 T3It5ng6haWlw==
Message-ID: <sashiko-outbox-284918@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/8] drm/meson: serialize component unbind with shutdown
To: "Guillaume La Roque" <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261222-meson-flip-fixes-v1-6-888a015f0f3c@baylibre.com>
References: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
 <20261222-meson-flip-fixes-v1-6-888a015f0f3c@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 20:19:15 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gZHJtL21lc29uOiBtZXNv
bl9kcnZfYmluZF9tYXN0ZXIoKSByYWNlcyB3aXRoCiAgbWVzb25fZHJ2X3NodXRkb3duKCkKLS0K
CmNvbW1pdCA0NmI5OTlmNmU2YTZkYzhhYTc0NzJhNWQzMjE2ZGU1Njk2ZTI4N2RiCkF1dGhvcjog
R3VpbGxhdW1lIExhIFJvcXVlIDxnbGFyb3F1ZUBiYXlsaWJyZS5jb20+Cgpkcm0vbWVzb246IHNl
cmlhbGl6ZSBjb21wb25lbnQgdW5iaW5kIHdpdGggc2h1dGRvd24KClRoaXMgY29tbWl0IGFkZHMg
bWVzb25fc2h1dGRvd25fbG9jayB0byBzZXJpYWxpemUgZHJ2ZGF0YSBhY2Nlc3MgYmV0d2Vlbgpt
ZXNvbl9kcnZfdW5iaW5kKCkgYW5kIG1lc29uX2Rydl9zaHV0ZG93bigpLCBhbmQgbW92ZXMKcGxh
dGZvcm1fc2V0X2RydmRhdGEoKSBhZnRlciBkcm1fZGV2X3JlZ2lzdGVyKCkuCgo+IGRpZmYgLS1n
aXQgYS9kcml2ZXJzL2dwdS9kcm0vbWVzb24vbWVzb25fZHJ2LmMgYi9kcml2ZXJzL2dwdS9kcm0v
bWVzb24vbWVzb25fZHJ2LmMKPiBpbmRleCA5MTBkYzNiNWJlNDY0Li5kYmY1Yzc1YjUxNjg3IDEw
MDY0NAo+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9tZXNvbi9tZXNvbl9kcnYuYwo+ICsrKyBiL2Ry
aXZlcnMvZ3B1L2RybS9tZXNvbi9tZXNvbl9kcnYuYwo+IEBAIC00NjEsMTIgKzQ2MSwxMSBAQCBz
dGF0aWMgaW50IG1lc29uX2Rydl9iaW5kX21hc3RlcihzdHJ1Y3QgZGV2aWNlICpkZXYsIGJvb2wg
aGFzX2NvbXBvbmVudHMpCj4gIAo+ICAJZHJtX2ttc19oZWxwZXJfcG9sbF9pbml0KGRybSk7Cj4g
IAo+IC0JcGxhdGZvcm1fc2V0X2RydmRhdGEocGRldiwgcHJpdik7Cj4gLQo+ICAJcmV0ID0gZHJt
X2Rldl9yZWdpc3Rlcihkcm0sIDApOwo+ICAJaWYgKHJldCkKPiAgCQlnb3RvIHVuaW5zdGFsbF9p
cnE7Cj4gIAo+ICsJcGxhdGZvcm1fc2V0X2RydmRhdGEocGRldiwgcHJpdik7Cj4gIAlkcm1fY2xp
ZW50X3NldHVwKGRybSwgTlVMTCk7Cj4gIAo+ICAJcmV0dXJuIDA7CgpbU2V2ZXJpdHk6IE1lZGl1
bV0KQ2FuIG1lc29uX2Rydl9iaW5kX21hc3RlcigpIHN0aWxsIHJhY2Ugd2l0aCBtZXNvbl9kcnZf
c2h1dGRvd24oKSBiZWNhdXNlCmJpbmQgbmV2ZXIgdGFrZXMgbWVzb25fc2h1dGRvd25fbG9jaz8K
CkluIGNvbXBvbmVudCBtb2RlLCBhIHN5c2ZzIGJpbmQgb2YgbWVzb24tZHctaGRtaSBnb2VzIHRo
cm91Z2gKZGV2aWNlX2RyaXZlcl9hdHRhY2goKSAtPiBfX2RyaXZlcl9wcm9iZV9kZXZpY2UoKSB3
aXRob3V0IGluY3JlbWVudGluZwpwcm9iZV9jb3VudCwgc28gd2FpdF9mb3JfZGV2aWNlX3Byb2Jl
KCkgaW4gZGV2aWNlX3NodXRkb3duKCkgZG9lcyBub3QKd2FpdCBmb3IgaXQsIGFuZCBiaW5kIGRv
ZXMgbm90IGhvbGQgdGhlIG1hc3RlciBkZXZpY2UgbG9jay4KCkNQVTAgKHN5c2ZzIGJpbmQpICAg
ICAgICAgICAgICAgICAgQ1BVMSAocmVib290KQptZXNvbl9kd19oZG1pX3Byb2JlKCkKICBjb21w
b25lbnRfYWRkKCkKICAgIG1lc29uX2Rydl9iaW5kX21hc3RlcigpCiAgICAgIGRybV9rbXNfaGVs
cGVyX3BvbGxfaW5pdCgpCiAgICAgIGRybV9kZXZfcmVnaXN0ZXIoKQogICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIGRldmljZV9zaHV0ZG93bigpCiAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICBtZXNvbl9kcnZfc2h1dGRvd24oKQogICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICBtdXRleF9sb2NrKCZtZXNvbl9zaHV0ZG93bl9sb2NrKQogICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBwbGF0Zm9ybV9nZXRfZHJ2ZGF0YSgp
IC8qIE5VTEwgKi8KICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgbXV0ZXhf
dW5sb2NrKCZtZXNvbl9zaHV0ZG93bl9sb2NrKQogICAgICBwbGF0Zm9ybV9zZXRfZHJ2ZGF0YSgp
CiAgICAgIGRybV9jbGllbnRfc2V0dXAoKSAgPC0tIGRpc3BsYXkgc3RheXMgYWN0aXZlIGFmdGVy
IHNodXRkb3duCgpEZWxheWluZyBwbGF0Zm9ybV9zZXRfZHJ2ZGF0YSgpIHdpZGVucyB0aGUgd2lu
ZG93IHdoZXJlIHNodXRkb3duIHNlZXMKTlVMTCBhbmQgc2tpcHMgZGlzcGxheSB0ZWFyZG93biwg
bGVhdmluZyBwb2xsaW5nIGFuZCBzY2Fub3V0IGFjdGl2ZSBpbnRvCm1lc29uX2VlX3B3cmNfc2h1
dGRvd24oKS4gVGhhdCByaXNrcyB0aGUgcmVib290IGhhbmcgZml4ZWQgYnkKZmEwYzE2Y2FmM2Q3
ICgiZHJtOiBtZXNvbl9kcnYgYWRkIHNodXRkb3duIGZ1bmN0aW9uIikuCgpUd28gcmVsYXRlZCBy
YWNlcyByZW1haW4gb24gdGhlIHNhbWUgcGF0aDogcGxhdGZvcm1fc2V0X2RydmRhdGEoKSB3cml0
ZXMKZGV2LT5kcml2ZXJfZGF0YSB3aXRob3V0IG1lc29uX3NodXRkb3duX2xvY2sgb3IgcmVsZWFz
ZS1hY3F1aXJlIG9yZGVyaW5nCmFnYWluc3QgbWVzb25fZHJ2X3NodXRkb3duKCkgb24gYXJtNjQs
IGFuZCBzaHV0ZG93biBjYW4gc3RpbGwgZmluaXNoCmJlZm9yZSBkcm1fY2xpZW50X3NldHVwKCkg
cnVucyBhbmQgcmUtZW5hYmxlcyBzY2Fub3V0LgoKU3luY2hyb25pemluZyBtZXNvbl9kcnZfYmlu
ZF9tYXN0ZXIoKSB3aXRoIG1lc29uX3NodXRkb3duX2xvY2sgYWNyb3NzCnB1Ymxpc2hpbmcgZHJ2
ZGF0YSBhbmQgc2V0dGluZyB1cCB0aGUgZGlzcGxheSB3b3VsZCBjbG9zZSB0aGVzZSB3aW5kb3dz
LgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNl
dC8yMDI2MTIyMi1tZXNvbi1mbGlwLWZpeGVzLXYxLTAtODg4YTAxNWYwZjNjQGJheWxpYnJlLmNv
bT9wYXJ0PTYKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFk
Lm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFt
bG9naWMK
