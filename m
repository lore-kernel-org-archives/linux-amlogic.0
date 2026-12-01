Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C349B606A31A
	for <linux-amlogic@archiver.kernel.org>; Tue,  1 Dec 2026 20:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jT3+wXVA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JKSw2RKb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CXvr8M4vYq/eyEzWpHb4s2+XiaA1HJNSzjgcYMK0738=; b=jT3+wXVA3sMo077x0TJiVmhgC7
	+ERK/9L3D1p3iAMOEpUZdHvTDfjmLvKxar7UqMuxMGsJ3c2rgNEjbQPl4pkdXIpt0blvUMgVDPNdJ
	J99JHiY4wo7wEwCfnvxpavJeWh1/Dfk/izbRlDa7FcVErplIhHux3B+HEJtWwa1m/rtCKjlLFXpdg
	L3wKFU7tZHSs8BGoZ0hh9P/8UZCf3se4Fjcf1Q6lgHzoRWlEveCB3fJU9L1tqruBhl9ZXYLhdFaPl
	yMDcmpuKZg5QV/DO88V5R9/wPG09qUfDmBzgnvwIJVJwtSdpWhkMmxbnt/L54hISWEzip3vjx0ELz
	PerOJRkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUQA-00000009MtN-3QEx;
	Tue, 01 Dec 2026 20:25:50 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUQ8-00000009MtC-3Qgc;
	Tue, 01 Dec 2026 20:25:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EC81F600D9;
	Tue,  1 Dec 2026 20:25:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 375DC1F00893;
	Tue,  1 Dec 2026 20:25:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156747;
	bh=UXkIjU+myqxnbmd4zAm8+kP4oN7MZfMRl1XcvOPSPnk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JKSw2RKbi72ZTjEbWo83RfnAWLrSKtaTI1TRGk/8DRsjZFyyVpV4Z9Foh7MYMudBS
	 ifZzYrOsqRQ+kUKgMUy87JmDVhB84M4kWpL8pDKPS3sb9+Uep/drVpjy6gmOwuws3a
	 1ymOQ2LYP0ZQGVkJnMdtrPdthnR9EoxbA/XGnhcztDQXvptZxz95Eng3hqkRAOrWKk
	 fxqJaRLFGfzwkKDaso6h73P+/jsHK6JcauE7gsfpkqZfQ0t9JstRtEia3+SXI6Lztb
	 Jaieos51VC8a5DKQCEs3fovSR6qOsDhZViKCHyRCTJv0nsd2tapT1dchO9K+gmz97z
	 AL2jSvyd3K4mg==
Message-ID: <sashiko-outbox-244195@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 05/13] phy: amlogic: meson-hdmi-tx: Add GXBB, GXL,
 GXM and G12A support
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-5-5ccdf57a6cf5@aliel.fr>
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-5-5ccdf57a6cf5@aliel.fr>
Date: Tue, 01 Dec 2026 20:25:46 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiBhbWxvZ2ljOiBt
aXNzaW5nIFBIWSBwcm92aWRlciByZWdpc3RyYXRpb24gaW4KICBtZXNvbl9oZG1pX3BoeV9hdXhf
cHJvYmUoKQotLQoKY29tbWl0IDljODNhOWM4YzY3MGMzZDNlNTdlZTRlOGFmOTIyNzk0M2U0Nzlh
MTcKQXV0aG9yOiBSb25hbGQgQ2xhdmVhdSA8bGludXgta2VybmVsLWRldkBhbGllbC5mcj4KCnBo
eTogYW1sb2dpYzogbWVzb24taGRtaS10eDogQWRkIEdYQkIsIEdYTCwgR1hNIGFuZCBHMTJBIHN1
cHBvcnQKClRoaXMgY29tbWl0IGV4dGVuZHMgdGhlIE1lc29uIEhETUkgVFggUEhZIGRyaXZlciB0
byBzdXBwb3J0IEdYQkIsIEdYTCwgR1hNLAphbmQgRzEyQSBTb0NzIGFzIGF1eGlsaWFyeSBkZXZp
Y2VzLCBpbXBsZW1lbnRpbmcgZ2VuZXJpYyBQSFkgSERNSQpjb25maWd1cmF0aW9uIGNhbGxiYWNr
cyBhbmQgYSBsZWdhY3kgY3JlYXRpb24gaGVscGVyLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9w
aHkvYW1sb2dpYy9waHktbWVzb24taGRtaS10eC5jIGIvZHJpdmVycy9waHkvYW1sb2dpYy9waHkt
bWVzb24taGRtaS10eC5jCj4gaW5kZXggZTRlNjA2YWI0ZWVmYS4uNjZiZjg0MTQxMWZkMiAxMDA2
NDQKPiAtLS0gYS9kcml2ZXJzL3BoeS9hbWxvZ2ljL3BoeS1tZXNvbi1oZG1pLXR4LmMKPiArKysg
Yi9kcml2ZXJzL3BoeS9hbWxvZ2ljL3BoeS1tZXNvbi1oZG1pLXR4LmMKWyAuLi4gXQo+ICtzdGF0
aWMgaW50IG1lc29uX2hkbWlfcGh5X2F1eF9wcm9iZShzdHJ1Y3QgYXV4aWxpYXJ5X2RldmljZSAq
YXV4ZGV2LAo+ICsJCQkJICAgIGNvbnN0IHN0cnVjdCBhdXhpbGlhcnlfZGV2aWNlX2lkICppZCkK
PiArewo+ICsJY29uc3Qgc3RydWN0IG1lc29uX2hkbWlfcGh5X2RhdGEgKmRhdGE7Cj4gKwlzdHJ1
Y3QgZGV2aWNlICpkZXYgPSAmYXV4ZGV2LT5kZXY7Cj4gKwlzdHJ1Y3QgZGV2aWNlX25vZGUgKnBh
cmVudF9ucCA9IGRldi0+cGFyZW50LT5vZl9ub2RlOwo+ICsJc3RydWN0IHJlZ21hcCAqaGhpOwo+
ICsJc3RydWN0IHBoeSAqcGh5Owo+ICsKPiArCWRhdGEgPSAoY29uc3Qgc3RydWN0IG1lc29uX2hk
bWlfcGh5X2RhdGEgKilpZC0+ZHJpdmVyX2RhdGE7Cj4gKwlpZiAoIWRhdGEpCj4gKwkJcmV0dXJu
IC1FSU5WQUw7Cj4gKwo+ICsJaGhpID0gc3lzY29uX25vZGVfdG9fcmVnbWFwKHBhcmVudF9ucCk7
Cj4gKwlpZiAoSVNfRVJSKGhoaSkpCj4gKwkJcmV0dXJuIGRldl9lcnJfcHJvYmUoZGV2LCBQVFJf
RVJSKGhoaSksCj4gKwkJCQkgICAgICJmYWlsZWQgdG8gZ2V0IEhISSByZWdtYXBcbiIpOwo+ICsK
PiArCXBoeSA9IG1lc29uX2hkbWlfcGh5X2FsbG9jKGRldiwgcGFyZW50X25wLCBoaGksIE5VTEws
IGRhdGEpOwo+ICsJaWYgKElTX0VSUihwaHkpKQo+ICsJCXJldHVybiBkZXZfZXJyX3Byb2JlKGRl
diwgUFRSX0VSUihwaHkpLAo+ICsJCQkJICAgICAiZmFpbGVkIHRvIGNyZWF0ZSBQSFlcbiIpOwo+
ICsKPiArCXJldHVybiAwOwo+ICt9CgpbU2V2ZXJpdHk6IE1lZGl1bV0KU2hvdWxkIG1lc29uX2hk
bWlfcGh5X2F1eF9wcm9iZSgpIHJlZ2lzdGVyIHRoZSBPRiBQSFkgcHJvdmlkZXIgd2l0aApkZXZt
X29mX3BoeV9wcm92aWRlcl9yZWdpc3RlcigpIGFmdGVyIG1lc29uX2hkbWlfcGh5X2FsbG9jKCks
IGluc3RlYWQgb2YKcmVseWluZyBvbiB0aGUgcGFyZW50IHN5c2N0cmwgZHJpdmVyIHJlZ2lzdGVy
aW5nIGl0IGJlZm9yZSBjcmVhdGluZyB0aGUKYXV4aWxpYXJ5IGRldmljZT8KCmRyaXZlcnMvc29j
L2FtbG9naWMvbWVzb24tZ3gtaGhpLXN5c2N0cmwuYzptZXNvbl9neF9oaGlfc3lzY3RybF9wcm9i
ZSgpIHsKICAgIC4uLgoJcGh5X3Byb3ZpZGVyID0gZGV2bV9vZl9waHlfcHJvdmlkZXJfcmVnaXN0
ZXIoZGV2LCBvZl9waHlfc2ltcGxlX3hsYXRlKTsKCWlmIChJU19FUlIocGh5X3Byb3ZpZGVyKSkK
CQlyZXR1cm4gZGV2X2Vycl9wcm9iZShkZXYsIFBUUl9FUlIocGh5X3Byb3ZpZGVyKSwKCQkJCSAg
ICAgImZhaWxlZCB0byByZWdpc3RlciBQSFkgcHJvdmlkZXJcbiIpOwoKCWF1eGRldiA9IGRldm1f
YXV4aWxpYXJ5X2RldmljZV9jcmVhdGUoZGV2LCBwaHlfYXV4X25hbWUsIE5VTEwpOwogICAgLi4u
Cn0KCkJlY2F1c2UgdGhlIHByb3ZpZGVyIGlzIGFscmVhZHkgbGl2ZSB3aXRoIG9mX3BoeV9zaW1w
bGVfeGxhdGUoKSBiZWZvcmUgdGhlCnN0cnVjdCBwaHkgZXhpc3RzLCBhbnkgY29uc3VtZXIgbG9v
a3VwIGJlZm9yZSBtZXNvbl9oZG1pX3BoeV9hdXhfcHJvYmUoKQpjb21wbGV0ZXMgKG9yIHdoZW4g
dGhpcyBkcml2ZXIgaXMgYSBub3QteWV0LWxvYWRlZCBtb2R1bGUsIGRlZmVycywgb3IgaXMKdW5i
b3VuZCkgZ2V0cyAtRU5PREVWIGZyb20gb2ZfcGh5X3NpbXBsZV94bGF0ZSgpIGluc3RlYWQgb2Yg
LUVQUk9CRV9ERUZFUi4KSW4gYWRkaXRpb24sIGRldm1fcGh5X2NyZWF0ZSgpIGluc2lkZSBtZXNv
bl9oZG1pX3BoeV9hbGxvYygpIHB1Ymxpc2hlcwpwaHktPmRldiB0byBwaHlfY2xhc3MgYmVmb3Jl
IHBoeV9zZXRfZHJ2ZGF0YShwaHksIHByaXYpIHJ1bnMsIGxlYXZpbmcgYQp3aW5kb3cgd2hlcmUg
YSBjb25jdXJyZW50IGNvbnN1bWVyIGNhbiBsb29rIHVwIHRoZSBQSFkgYW5kIGludm9rZSBwaHlf
b3BzCndpdGggYSBOVUxMIHByaXYgcG9pbnRlci4KClNpbmNlIGF1eGlsaWFyeV9kZXZpY2VfY3Jl
YXRlKCkgYWxyZWFkeSBjb3BpZXMgdGhlIHBhcmVudCBPRiBub2RlIHRvCmF1eGRldi0+ZGV2Lm9m
X25vZGUsIHJlZ2lzdGVyaW5nIHRoZSBwcm92aWRlciBoZXJlIG9uIGRldiBhZnRlcgptZXNvbl9o
ZG1pX3BoeV9hbGxvYygpIChhcyBtZXNvbl9oZG1pX3BoeV9wbGF0Zm9ybV9wcm9iZSgpIGRvZXMp
IGF2b2lkcwpib3RoIGlzc3VlcyBhbmQgdGllcyB0aGUgcHJvdmlkZXIgbGlmZXRpbWUgdG8gdGhl
IGF1eGlsaWFyeSBkcml2ZXIuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNo
aWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjAxLW1lc29uLWRybS1jcmVhdGUtaGRtaXR4LXBoeS12
Ni0wLTVjY2RmNTdhNmNmNUBhbGllbC5mcj9wYXJ0PTUKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4
LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
