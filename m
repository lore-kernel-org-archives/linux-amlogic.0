Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A5F606A32C
	for <linux-amlogic@archiver.kernel.org>; Thu, 17 Dec 2026 16:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lQvJ1Ui3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5kX7Emx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GKqdn5FR65/kMHnq8quxCNARir6pHUGF1T4nRi2DsC4=; b=lQvJ1Ui3XLLgzQq+BBUX3HgA0x
	DixlAMnCMsp4sSFczVw8ixlBa1BW0UnNnG7v29GObDk1+meSvEBc2oOmD1a13hevV8YAYBfkWgXII
	AsU/arwrt5gQQxR6IxdzKDqwDWLiIAi43gOO6MIoI2kel99OypgPcCtyewT8Nr4/iclWl4CtYR0p8
	XA2/9nw7OF9fTSp0yj5RQXW8xfZk157zDBIrHis98iyx1O8zJC2LvN144/xwzgx5yS7CrmjKaIdll
	gKnmiF920YgPokrxF7m9LmBMthSI710Lxq9uELMPDN6pNoF3ykedhmYXhp8pdmioRcZcSo3T5N1uZ
	jn5IhKsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeE49-0000000HJab-2vug;
	Thu, 17 Dec 2026 16:10:49 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeE47-0000000HJaS-2oYQ
	for linux-amlogic@lists.infradead.org;
	Thu, 17 Dec 2026 16:10:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7D162468C7;
	Thu, 17 Dec 2026 16:10:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C34251F0154C;
	Thu, 17 Dec 2026 16:02:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797523346;
	bh=Sq4WciydMjUs2PP1p6+nyGRlTsZ5W2f/LU74kygQusc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F5kX7EmxE26x8p3hHjC1ZTtikj1U2CSLjoR39tOC16/iWJGD2PArUX2jN6D1s6jB6
	 OEejFW43L5HBBPiEwwe7TRpVODA1H2lBw5FDoqCvyiZ4yZxYxXeWDxYl8bmy0rl6cy
	 KeoKyhXBpATfjVpBC4u8bH6A6MLD9Uuwgh46jePEHHaiN1zC1W8SkhXiBvmxZkfAo3
	 lEFTFPin+bKCmlVwgqhskGPehF3QNR2KFaZs1vbh+l3Oftaw4tBGSD7lsBxaUdn+Rd
	 odkGplg+/AliCny3iT/Bmz0nQM1xmepx1WD30KkH2Plqq27nfUsYyfYe9kzEJYpUNx
	 XegBLo+zPz9sw==
Message-ID: <sashiko-outbox-275610@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: meson-vrtc: arm the wake-up alarm at power-off
To: "Jerome Brunet" <jbrunet@baylibre.com>
Cc: linux-rtc@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261217-amlogic-shutdown-rtc-v1-1-da21eb89012b@baylibre.com>
References: <20261217-amlogic-shutdown-rtc-v1-1-da21eb89012b@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 16:02:25 +0000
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIHJ0YzogbWVzb24tdnJ0
Yzogc3RhbGUgQU9fREVCVUdfUkVHMiBub3QgY2xlYXJlZCBvbiBwcm9iZSBvcgogIHBvd2VyLW9m
ZgotIFtMb3ddIHJ0YzogbWVzb24tdnJ0YzogdW5zeW5jaHJvbml6ZWQgYWxhcm1fdGltZSBhY2Nl
c3MgaW4KICBtZXNvbl92cnRjX3NodXRkb3duKCkKLS0KCmNvbW1pdCAyNmEzN2VlZTVjYmQ0ODEy
MjVlNWFkZThmZDI1OTRmNGQxZDRkY2UxCkF1dGhvcjogSmVyb21lIEJydW5ldCA8amJydW5ldEBi
YXlsaWJyZS5jb20+CgpydGM6IG1lc29uLXZydGM6IGFybSB0aGUgd2FrZS11cCBhbGFybSBhdCBw
b3dlci1vZmYKClRoaXMgY29tbWl0IGZhY3RvcnMgdGhlIHdha2UtdXAgYWxhcm0gcHJvZ3JhbW1p
bmcgb3V0IG9mCm1lc29uX3ZydGNfc3VzcGVuZCgpIGludG8gbWVzb25fdnJ0Y19hcm1fd2FrZXVw
KCkgYW5kIGFkZHMgYSBzaHV0ZG93bgpjYWxsYmFjayB0aGF0IGludm9rZXMgaXQgb24gU1lTVEVN
X1BPV0VSX09GRi4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvcnRjL3J0Yy1tZXNvbi12cnRjLmMg
Yi9kcml2ZXJzL3J0Yy9ydGMtbWVzb24tdnJ0Yy5jCj4gaW5kZXggZTVmOWYwNWZmZWUwNC4uYmY4
NWYxM2RkNjNjYyAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3J0Yy9ydGMtbWVzb24tdnJ0Yy5jCj4g
KysrIGIvZHJpdmVycy9ydGMvcnRjLW1lc29uLXZydGMuYwoKWyAuLi4gXQoKPiBAQCAtMTM1LDgg
KzE0MSwxNiBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IG9mX2RldmljZV9pZCBtZXNvbl92cnRjX2R0
X21hdGNoW10gPSB7Cj4gIH07Cj4gIE1PRFVMRV9ERVZJQ0VfVEFCTEUob2YsIG1lc29uX3ZydGNf
ZHRfbWF0Y2gpOwo+ICAKPiArLyogVGhlIGZpcm13YXJlIGtlZXBzIHRoZSBhbGFybSB0aHJvdWdo
IHBvd2VyLW9mZiBhbmQgcG93ZXJzIHRoZSBzeXN0ZW0gYmFjayBvbi4gKi8KPiArc3RhdGljIHZv
aWQgbWVzb25fdnJ0Y19zaHV0ZG93bihzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2KQo+ICt7
Cj4gKwlpZiAoc3lzdGVtX3N0YXRlID09IFNZU1RFTV9QT1dFUl9PRkYpCj4gKwkJbWVzb25fdnJ0
Y19hcm1fd2FrZXVwKCZwZGV2LT5kZXYpOwo+ICt9Cj4gKwo+ICBzdGF0aWMgc3RydWN0IHBsYXRm
b3JtX2RyaXZlciBtZXNvbl92cnRjX2RyaXZlciA9IHsKPiAgCS5wcm9iZSA9IG1lc29uX3ZydGNf
cHJvYmUsCj4gKwkuc2h1dGRvd24gPSBtZXNvbl92cnRjX3NodXRkb3duLAo+ICAJLmRyaXZlciA9
IHsKPiAgCQkubmFtZSA9ICJtZXNvbi12cnRjIiwKPiAgCQkub2ZfbWF0Y2hfdGFibGUgPSBtZXNv
bl92cnRjX2R0X21hdGNoLAoKW1NldmVyaXR5OiBNZWRpdW1dCkNhbiB0aGlzIGxlYXZlIGEgc3Rh
bGUgd2FrZS11cCBkZWxheSBpbiB2cnRjLT5pb19hbGFybSBhY3Jvc3MgYm9vdHM/CgpPbiBzdXNw
ZW5kLCBtZXNvbl92cnRjX3Jlc3VtZSgpIGV4cGxpY2l0bHkgY2xlYXJzIHZydGMtPmlvX2FsYXJt
IHRvIDAgb24Kd2FrZS11cC4gIEFmdGVyIHBvd2VyLW9mZiwgdGhlIHN5c3RlbSBjb21lcyBiYWNr
IHRocm91Z2ggbWVzb25fdnJ0Y19wcm9iZSgpCmluc3RlYWQsIHdoaWNoIG5ldmVyIGNsZWFycyB2
cnRjLT5pb19hbGFybSwgYW5kIG1lc29uX3ZydGNfYXJtX3dha2V1cCgpCmxlYXZlcyBpdCB1bnRv
dWNoZWQgd2hlbiB2cnRjLT5hbGFybV90aW1lIGlzIDAgb3IgYWxyZWFkeSBpbiB0aGUgcGFzdC4K
CklmIHRoZSBzeXN0ZW0gaXMgcG93ZXJlZCBvZmYgd2l0aCBhbiBhbGFybSBhcm1lZCBhbmQgdGhl
biBib290ZWQgdmlhIGEKbm9uLWFsYXJtIHNvdXJjZSAob3Igb24gZmlybXdhcmUgdGhhdCBkb2Vz
IG5vdCBjbGVhciB0aGUgcmVnaXN0ZXIpLCBhIGxhdGVyCm5vcm1hbCBwb3dlci1vZmYgb3Igc3Vz
cGVuZCB3aXRob3V0IGFuIGFsYXJtIGNhbiB1bmV4cGVjdGVkbHkgd2FrZSB0aGUKc3lzdGVtIGJh
Y2sgb24uCgpDbGVhcmluZyB2cnRjLT5pb19hbGFybSBpbiBtZXNvbl92cnRjX3Byb2JlKCkgKG9y
IHdyaXRpbmcgMCBpbgptZXNvbl92cnRjX2FybV93YWtldXAoKSB3aGVuIG5vIGZ1dHVyZSBhbGFy
bSBpcyBwZW5kaW5nKSB3b3VsZCBwcmV2ZW50CnN0YWxlIHZhbHVlcyBmcm9tIHN1cnZpdmluZyBh
Y3Jvc3MgYm9vdHMuCgpbU2V2ZXJpdHk6IExvd10KSXMgdnJ0Yy0+YWxhcm1fdGltZSBhY2Nlc3Nl
ZCB3aXRob3V0IHN5bmNocm9uaXphdGlvbiBoZXJlPwoKa2VybmVsX3Bvd2VyX29mZigpIGNhbGxz
IGRldmljZV9zaHV0ZG93bigpIGJlZm9yZSBzdG9wcGluZyB1c2Vyc3BhY2UgdGFza3MKb3Igd29y
a3F1ZXVlcywgaG9sZGluZyBvbmx5IGRldmljZV9sb2NrKCkuICBNZWFud2hpbGUsCm1lc29uX3Zy
dGNfc2V0X2FsYXJtKCkgdXBkYXRlcyB2cnRjLT5hbGFybV90aW1lIHVuZGVyIHJ0Yy0+b3BzX2xv
Y2ssIHdoaWNoCm1lc29uX3ZydGNfc2h1dGRvd24oKSBkb2VzIG5vdCBob2xkOgoKQ1BVMCAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIENQVTEKa2VybmVsX3Bvd2VyX29mZigpCiAgZGV2aWNl
X3NodXRkb3duKCkKICAgIG1lc29uX3ZydGNfc2h1dGRvd24oKQogICAgICBtZXNvbl92cnRjX2Fy
bV93YWtldXAoKQogICAgICAgIGlmICh2cnRjLT5hbGFybV90aW1lKQogICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgcnRjX3NldF9hbGFybSgpCiAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIG11dGV4X2xvY2soJnJ0Yy0+b3BzX2xvY2spCiAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIG1lc29uX3ZydGNfc2V0X2FsYXJtKCkKICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICB2cnRjLT5hbGFybV90aW1lID0gMAogICAgICAgIHZydGMt
PmFsYXJtX3RpbWUgLSBsb2NhbF90aW1lICA8LS0gZGF0YSByYWNlIC8gYm9ndXMgZGVsdGEKCkJl
Y2F1c2UgbWVzb25fdnJ0Y19hcm1fd2FrZXVwKCkgcmVhZHMgdnJ0Yy0+YWxhcm1fdGltZSBtdWx0
aXBsZSB0aW1lcyB3aXRoCnBsYWluIGxvYWRzLCBhIGNvbmN1cnJlbnQgYWxhcm0gdXBkYXRlIGNh
dXNlcyBhIGRhdGEgcmFjZSBhbmQgY2FuIGNvbXB1dGUgYQpib2d1cyBvciBkcm9wcGVkIHdha2Ut
dXAgZGVsYXkuCgpVc2luZyBSRUFEX09OQ0UoKS9XUklURV9PTkNFKCkgKG9yIGxvY2tpbmcpIGFu
ZCByZWFkaW5nIHZydGMtPmFsYXJtX3RpbWUKaW50byBhIGxvY2FsIHZhcmlhYmxlIG9uY2UgaW4g
bWVzb25fdnJ0Y19hcm1fd2FrZXVwKCkgd291bGQgYXZvaWQgdGhlIHJhY2UuCgotLSAKU2FzaGlr
byBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjE3LWFt
bG9naWMtc2h1dGRvd24tcnRjLXYxLTEtZGEyMWViODkwMTJiQGJheWxpYnJlLmNvbT9wYXJ0PTEK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFt
bG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRw
Oi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
