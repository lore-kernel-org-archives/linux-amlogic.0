Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB683606A31A
	for <linux-amlogic@archiver.kernel.org>; Mon, 21 Dec 2026 20:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QtcFQhmd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EcM+BLDy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=usMtJTPsAOrlgilr12CcTleQWEdbrvKbWB3nIz6+AKU=; b=QtcFQhmdsqDH2M9HYw8VipakX6
	heit2ngIU5I3aAQzP6ev4ttx3tZjtFKxxjijZyTAxocLdAzdOKbkdGdvvzO403BqEUKtKitE3zNDt
	01T/NhKnM+gDoqsJoDO7RG9z+2kKhqpZYyj9CetuUUlozat30+uGYEXzQEBlN8KNZzyJlHEeMBvRL
	w9huBOrp5ZqqH/RyLC9FzuDaF2vcfuxCkSBVwfgG0UU4+5NqvoXJJWn9btAzo7J4FsS+M4b6ulWsm
	cduXVVBeZq2mQ4Sar0uCdI44++3nBdXg3O3jzwhfbxAThPusMk3qEdc/EEYRCrAayRZUYPCN2HM19
	vc1dECCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjrV-00000009B0f-2s17;
	Mon, 21 Dec 2026 20:20:01 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjrU-00000009B0K-3krc
	for linux-amlogic@lists.infradead.org;
	Mon, 21 Dec 2026 20:20:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3BDD860107;
	Mon, 21 Dec 2026 20:20:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC51B1F000D9;
	Mon, 21 Dec 2026 20:19:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797884399;
	bh=29xtbRbrXSjBv3rSjWgnjmPqDyLONhTsPuAQ+WdNM2Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EcM+BLDy0rRiV6rZzJ9gS+BQpcKrfXNdnK5JEFX1iOG8i4QEAc3RTXWhAbeqgc6nk
	 BOnMeNOWS9m6pepXyS2Zl9To0cvrIarCMtMd75GjxmhDI+RYsd8ExNhaw27Q7NY/vc
	 HkHvHEH8LRF71zsncd46pbR5MD/QXQGO6sIokWBnaqWEEaTeMt0Uc5wljO8Mz+p5RE
	 MNZfP/FfRGfl9Bc++TpVEbHckcSsu6J4liUIjSCLRtU4t/33oDqseuEz+9hhdYze5O
	 W1jaqCr5jAGB7/m6cuwQz5zrXCxPkznOHS2GidszCy8S5z4hHuavKJzXGuAjwKCTJA
	 JvrcK2Ui+ZyaQ==
Message-ID: <sashiko-outbox-283225@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] ASoC: Drop __maybe_unused for various *_device_id
To: =?utf-8?b?VXdlIEtsZWluZS1Lw7ZuaWc=?= <u.kleine-koenig@baylibre.com>
Cc: linux-sound@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <c9b9478eb6e1fe82cfb701b7030f07214d1f2435.1797875522.git.u.kleine-koenig@baylibre.com>
References: <cover.1797875522.git.u.kleine-koenig@baylibre.com>
 <c9b9478eb6e1fe82cfb701b7030f07214d1f2435.1797875522.git.u.kleine-koenig@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 20:19:59 +0000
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIEFTb0M6IGd0bTYwMTog
TlVMTCBkZXJlZmVyZW5jZSBpbiBndG02MDFfcGxhdGZvcm1fcHJvYmUoKSBvbgogIEFDUEkgUFJQ
MDAwMQotIFtNZWRpdW1dIEFTb0M6IGFrNTU1ODogQUs1NTUyIG1pc2lkZW50aWZpZWQgYXMgQUs1
NTU4IGluCiAgYWs1NTU4X2kyY19wcm9iZSgpIHZpYSBBQ1BJCi0tCgpjb21taXQgMDQ2YzBiODMx
YzgyNTk4MjZmZTNkNDc3OWI3ZTBmNTE5ZDgwMzFkMQpBdXRob3I6IFV3ZSBLbGVpbmUtS8O2bmln
IDx1LmtsZWluZS1rb2VuaWdAYmF5bGlicmUuY29tPgoKQVNvQzogRHJvcCBfX21heWJlX3VudXNl
ZCBmb3IgdmFyaW91cyAqX2RldmljZV9pZAoKVGhpcyBjb21taXQgcmVtb3ZlcyBfX21heWJlX3Vu
dXNlZCBmcm9tIG9mX2RldmljZV9pZCBhbmQgYWNwaV9kZXZpY2VfaWQKdGFibGVzIGFjcm9zcyAy
OSBBU29DIGRyaXZlcnMgYW5kIGRyb3BzIHRoZSBjb3JyZXNwb25kaW5nIG9mX21hdGNoX3B0cigp
CmFuZCBBQ1BJX1BUUigpIHdyYXBwZXJzIGZyb20gdGhlaXIgZHJpdmVyIHN0cnVjdHMuCgo+IGRp
ZmYgLS1naXQgYS9zb3VuZC9zb2MvY29kZWNzL2FrNTU1OC5jIGIvc291bmQvc29jL2NvZGVjcy9h
azU1NTguYwo+IGluZGV4IDljZWJjYWY4Yjc0YzUuLjhlODAwYWUxZDM0YWQgMTAwNjQ0Cj4gLS0t
IGEvc291bmQvc29jL2NvZGVjcy9hazU1NTguYwo+ICsrKyBiL3NvdW5kL3NvYy9jb2RlY3MvYWs1
NTU4LmMKClsgLi4uIF0KCj4gQEAgLTUwNCw3ICs1MDQsNyBAQCBNT0RVTEVfREVWSUNFX1RBQkxF
KG9mLCBhazU1NThfaTJjX2R0X2lkcyk7Cj4gIHN0YXRpYyBzdHJ1Y3QgaTJjX2RyaXZlciBhazU1
NThfaTJjX2RyaXZlciA9IHsKPiAgCS5kcml2ZXIgPSB7Cj4gIAkJLm5hbWUgPSAiYWs1NTU4IiwK
PiAtCQkub2ZfbWF0Y2hfdGFibGUgPSBvZl9tYXRjaF9wdHIoYWs1NTU4X2kyY19kdF9pZHMpLAo+
ICsJCS5vZl9tYXRjaF90YWJsZSA9IGFrNTU1OF9pMmNfZHRfaWRzLAo+ICAJCS5wbSA9IHBtX3B0
cigmYWs1NTU4X3BtKSwKPiAgCX0sCj4gIAkucHJvYmUgPSBhazU1NThfaTJjX3Byb2JlLAoKW1Nl
dmVyaXR5OiBNZWRpdW1dCkNhbiByZW1vdmluZyBvZl9tYXRjaF9wdHIoKSBjYXVzZSBhbiBBSzU1
NTIgdG8gYmUgbWlzaWRlbnRpZmllZCBhcyBhbgpBSzU1NTggb24gQ09ORklHX09GPW4sIENPTkZJ
R19BQ1BJPXkgYnVpbGRzPwoKV2l0aCBvZl9tYXRjaF90YWJsZSB1bmNvbmRpdGlvbmFsbHkgc2V0
LCBhbiBBQ1BJIFBSUDAwMDEgZGV2aWNlIHdpdGgKY29tcGF0aWJsZSAiYXNhaGkta2FzZWksYWs1
NTUyIiBjYW4gbm93IHByb2JlIHRoaXMgZHJpdmVyLiAgSG93ZXZlciwKYWs1NTU4X2kyY19wcm9i
ZSgpIHN0aWxsIGNhbGxzIG9mX2RldmljZV9nZXRfbWF0Y2hfZGF0YSgmaTJjLT5kZXYpLCB3aGlj
aApyZXR1cm5zIE5VTEwgdW5kZXIgQ09ORklHX09GPW4uCgpCZWNhdXNlIEFLNTU1OCBpcyAwIGlu
IGVudW0gYWs1NTV4X3R5cGUsIGNhc3RpbmcgTlVMTCB0byBkZXZfaWQgc2lsZW50bHkKaGl0cyBj
YXNlIEFLNTU1OCBhbmQgcmVnaXN0ZXJzIHRoZSA4LWNoYW5uZWwgQUs1NTU4IGNvbXBvbmVudCBh
bmQgREFJCmluc3RlYWQgb2YgQUs1NTUyLiAgVXNpbmcgZGV2aWNlX2dldF9tYXRjaF9kYXRhKCkg
b3IgaTJjX2dldF9tYXRjaF9kYXRhKCkKaW4gYWs1NTU4X2kyY19wcm9iZSgpIHdvdWxkIGhhbmRs
ZSBBQ1BJIFBSUDAwMDEgbWF0Y2ggZGF0YSBwcm9wZXJseS4KClsgLi4uIF0KCj4gZGlmZiAtLWdp
dCBhL3NvdW5kL3NvYy9jb2RlY3MvZ3RtNjAxLmMgYi9zb3VuZC9zb2MvY29kZWNzL2d0bTYwMS5j
Cj4gaW5kZXggMWYxNjVlNDY3MDFmNi4uMTkyNzJmY2NmMWU4ZCAxMDA2NDQKPiAtLS0gYS9zb3Vu
ZC9zb2MvY29kZWNzL2d0bTYwMS5jCj4gKysrIGIvc291bmQvc29jL2NvZGVjcy9ndG02MDEuYwoK
WyAuLi4gXQoKPiBAQCAtOTYsNyArOTYsNyBAQCBNT0RVTEVfREVWSUNFX1RBQkxFKG9mLCBndG02
MDFfY29kZWNfb2ZfbWF0Y2gpOwo+ICBzdGF0aWMgc3RydWN0IHBsYXRmb3JtX2RyaXZlciBndG02
MDFfY29kZWNfZHJpdmVyID0gewo+ICAJLmRyaXZlciA9IHsKPiAgCQkubmFtZSA9ICJndG02MDEi
LAo+IC0JCS5vZl9tYXRjaF90YWJsZSA9IG9mX21hdGNoX3B0cihndG02MDFfY29kZWNfb2ZfbWF0
Y2gpLAo+ICsJCS5vZl9tYXRjaF90YWJsZSA9IGd0bTYwMV9jb2RlY19vZl9tYXRjaCwKPiAgCX0s
Cj4gIAkucHJvYmUgPSBndG02MDFfcGxhdGZvcm1fcHJvYmUsCj4gIH07CgpbU2V2ZXJpdHk6IE1l
ZGl1bV0KRG9lcyBkcm9wcGluZyBvZl9tYXRjaF9wdHIoKSBpbnRyb2R1Y2UgYSBOVUxMIHBvaW50
ZXIgZGVyZWZlcmVuY2UgaW4KZ3RtNjAxX3BsYXRmb3JtX3Byb2JlKCkgd2hlbiBwcm9iaW5nIGFu
IEFDUEkgUFJQMDAwMSBkZXZpY2U/CgpPbiBDT05GSUdfT0Y9biwgQ09ORklHX0FDUEk9eSBidWls
ZHMsIGFuIEFDUEkgUFJQMDAwMSBkZXZpY2UgbWF0Y2hpbmcKIm9wdGlvbixndG02MDEiIGNhbiBu
b3cgYmluZC4gIGd0bTYwMV9wbGF0Zm9ybV9wcm9iZSgpIHRoZW4gZ2V0cyBOVUxMIGZyb20Kb2Zf
ZGV2aWNlX2dldF9tYXRjaF9kYXRhKCkgYW5kIHBhc3NlcyBpdCB3aXRoIG51bV9kYWkgPSAxIHRv
CmRldm1fc25kX3NvY19yZWdpc3Rlcl9jb21wb25lbnQoKS4KCkJlY2F1c2Ugc29jX2NvbXBvbmVu
dF9kZXZfZ3RtNjAxIHNldHMgZW5kaWFubmVzcyA9IDEsCnNuZF9zb2NfY29tcG9uZW50X3JlZ2lz
dGVyKCkgcGFzc2VzICZkYWlfZHJ2WzBdLnBsYXliYWNrIHRvCmNvbnZlcnRfZW5kaWFubmVzc19m
b3JtYXRzKCkgYW5kIGRlcmVmZXJlbmNlcyBOVUxMLiAgVXNpbmcKZGV2aWNlX2dldF9tYXRjaF9k
YXRhKCkgYW5kIGNoZWNraW5nIGZvciBOVUxMIHdvdWxkIHByZXZlbnQgdGhpcy4KCi0tIApTYXNo
aWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvY292ZXIuMTc5
Nzg3NTUyMi5naXQudS5rbGVpbmUta29lbmlnQGJheWxpYnJlLmNvbT9wYXJ0PTMKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFp
bGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
