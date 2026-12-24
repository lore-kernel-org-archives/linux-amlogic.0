Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7CA4606A31A
	for <linux-amlogic@archiver.kernel.org>; Thu, 24 Dec 2026 06:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oiI8w1It;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gwAMnX/U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/ANpxBVhOdUtP4vvrPyWuFQ97fuc+C0s4iFvu0ssBIQ=; b=oiI8w1It+IvgixaADRgdrHkGkK
	Ig7jZV3zpUVDno+Ys3H15IQZheUaLoIyb5N0N7B5ca6qzO0JDZAEof6HoMaKjf4VZY4wo3SNDY/CA
	Zz2JkfDhhxGDfIPO7pXd7TD6xo+SePDsHN3AF9mzkVAYRjvgXsWpM/qhKl4pGrrbMtS0vu3WIgzgg
	GN2Kz6yu6GxZvoVJrCktHjtoR+qi7pDovotb7e6+LDpVwnRnaUl4V8xqupaKD3mzkHLIoJPvBOWOo
	54yPjwMHMG358CjkIHE+9uC7bba7sMAemfhjblZjYYJCRlySopzhDp/Sh9vNSx28jK3I5lxrAWzOZ
	Pa2POquA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgcd8-0000000EaE7-2U5j;
	Thu, 24 Dec 2026 06:48:50 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgcd7-0000000EaE1-0huS
	for linux-amlogic@lists.infradead.org;
	Thu, 24 Dec 2026 06:48:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 49D92601B7;
	Thu, 24 Dec 2026 06:48:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD8DA1F000D9;
	Thu, 24 Dec 2026 06:48:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798094927;
	bh=LGOEYN3eEkaToW4WN3EGvzylxKssTT+ed2xPh4meXh8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gwAMnX/UVkGah6sohqIapImxBGMpwu4KzMBbIGxmmUExuo2+TfzG+mKWD/YE8X17r
	 /VZAq57G/AqqypqRl+fzqvsW9qmoMtPFxQzFLN5LRJFOairXeby/lMwZJrYG2yONTY
	 FXlIuN2i+oB9C5Dzy9K9XclBBxAocAQlq9I/HmpIIWeJSrlhjZ5LoJk+uk0ifJaojX
	 ZkQSL+ug1caR5N82JXmsx32SZvk+4iIP/uPrHedYRjRgjQt89tpYF5Jgzpa69px+qd
	 17vhrlxicuDvqGHOdmsYYJmmwzAM+nOVVC4F+JNdfBQaXDU/rkYdJPI1tDFrzaSl2q
	 686T5r/DNxKOg==
Message-ID: <sashiko-outbox-286948@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/2] thermal: amlogic: Add support for A9 thermal
 controller
To: "Xianwei Zhao" <xianwei.zhao@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261224-a9-thermal-v8-2-a29f54d8c6b9@amlogic.com>
References: <20261224-a9-thermal-v8-0-a29f54d8c6b9@amlogic.com>
 <20261224-a9-thermal-v8-2-a29f54d8c6b9@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 06:48:47 +0000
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIHRoZXJtYWw6IGFtbG9naWM6
IGludmVydGVkIHJlc2V0X3RlbXAgY2hlY2sgaW4gZW5hYmxlIGFuZAogIGRpc2FibGUKLS0KCmNv
bW1pdCBhNjU5YzBjN2FlYzYyZWU5NGJmNTZjNTYwNjY0M2Q3NjhkZDRjZmI4CkF1dGhvcjogWGlh
bndlaSBaaGFvIDx4aWFud2VpLnpoYW9AYW1sb2dpYy5jb20+Cgp0aGVybWFsOiBhbWxvZ2ljOiBB
ZGQgc3VwcG9ydCBmb3IgQTkgdGhlcm1hbCBjb250cm9sbGVyCgpUaGlzIGNvbW1pdCBhZGRzIEFt
bG9naWMgQTkgdGhlcm1hbCBjb250cm9sbGVyIHN1cHBvcnQgd2l0aCBpdHMKY2FsaWJyYXRpb24g
cGFyYW1ldGVycyBhbmQgaGFyZHdhcmUgb3Zlci10ZW1wZXJhdHVyZSByZXNldCBjb25maWd1cmF0
aW9uLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy90aGVybWFsL2FtbG9naWNfdGhlcm1hbC5jIGIv
ZHJpdmVycy90aGVybWFsL2FtbG9naWNfdGhlcm1hbC5jCj4gaW5kZXggODk3MWM1MzA0ZTVkZC4u
YzQ3MDgyNTA2YzgxZiAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3RoZXJtYWwvYW1sb2dpY190aGVy
bWFsLmMKPiArKysgYi9kcml2ZXJzL3RoZXJtYWwvYW1sb2dpY190aGVybWFsLmMKClsgLi4uIF0K
Cj4gQEAgLTE0Niw2ICsyMTQsOCBAQCBzdGF0aWMgaW50IGFtbG9naWNfdGhlcm1hbF9lbmFibGUo
c3RydWN0IGFtbG9naWNfdGhlcm1hbCAqZGF0YSkKPiAgCXJldCA9IGNsa19idWxrX3ByZXBhcmVf
ZW5hYmxlKGRhdGEtPm51bV9jbGtzLCBkYXRhLT5jbGtzKTsKPiAgCWlmIChyZXQpCj4gIAkJcmV0
dXJuIHJldDsKPiArCWlmICghZGF0YS0+ZGF0YS0+cmVzZXRfdGVtcCkKPiArCQlhbWxvZ2ljX3Rz
ZW5zb3Jfc2V0dXBfaHdfcmVzZXQoZGF0YSk7Cj4gIAo+ICAJcmVnbWFwX3VwZGF0ZV9iaXRzKGRh
dGEtPnJlZ21hcCwgVFNFTlNPUl9DRkdfUkVHMSwKPiAgCQkJICAgVFNFTlNPUl9DRkdfUkVHMV9F
TkFCTEUsIFRTRU5TT1JfQ0ZHX1JFRzFfRU5BQkxFKTsKPiBAQCAtMTU1LDYgKzIyNSw5IEBAIHN0
YXRpYyBpbnQgYW1sb2dpY190aGVybWFsX2VuYWJsZShzdHJ1Y3QgYW1sb2dpY190aGVybWFsICpk
YXRhKQo+ICAKPiAgc3RhdGljIHZvaWQgYW1sb2dpY190aGVybWFsX2Rpc2FibGUoc3RydWN0IGFt
bG9naWNfdGhlcm1hbCAqZGF0YSkKPiAgewo+ICsJaWYgKCFkYXRhLT5kYXRhLT5yZXNldF90ZW1w
KQo+ICsJCXJlZ21hcF91cGRhdGVfYml0cyhkYXRhLT5yZWdtYXAsIFRTRU5TT1JfQ0ZHX1JFRzIs
Cj4gKwkJCQkgICBUU0VOU09SX0NGR19SRUcyX0VOQUJMRSwgMCk7Cj4gIAlyZWdtYXBfdXBkYXRl
X2JpdHMoZGF0YS0+cmVnbWFwLCBUU0VOU09SX0NGR19SRUcxLAo+ICAJCQkgICBUU0VOU09SX0NG
R19SRUcxX0VOQUJMRSwgMCk7Cj4gIAljbGtfYnVsa19kaXNhYmxlX3VucHJlcGFyZShkYXRhLT5u
dW1fY2xrcywgZGF0YS0+Y2xrcyk7CgpbU2V2ZXJpdHk6IEhpZ2hdCkFyZSB0aGUgcmVzZXRfdGVt
cCBjaGVja3MgaW4gYW1sb2dpY190aGVybWFsX2VuYWJsZSgpIGFuZAphbWxvZ2ljX3RoZXJtYWxf
ZGlzYWJsZSgpIGludmVydGVkPwoKYW1sb2dpY190aGVybWFsX3Byb2JlKCkgY29tcHV0ZXMgcmVz
ZXRfdGVtcF9jb2RlIHdoZW4gcmVzZXRfdGVtcCBpcwpub24temVybywgd2hpY2ggaXMgb25seSB0
cnVlIGZvciBBOSAoMTEwMDAwKS4gIFdpdGggIWRhdGEtPmRhdGEtPnJlc2V0X3RlbXAKaGVyZSwg
QTkgbmV2ZXIgc2V0cyB1cCBvciBkaXNhYmxlcyBUU0VOU09SX0NGR19SRUcyLgoKT24gZXhpc3Rp
bmcgU29DcyAoRzEyQSwgQTEsIFQ3KSwgcmVzZXRfdGVtcCBhbmQgcmVzZXRfdGVtcF9jb2RlIGFy
ZSBib3RoIDAsCnNvIGFtbG9naWNfdGhlcm1hbF9lbmFibGUoKSBhcm1zIFRTRU5TT1JfQ0ZHX1JF
RzIgd2l0aCByZWJvb3QgY29kZSAwIG9uCnByb2JlIGFuZCByZXN1bWUsIHdoaWNoIGNhbiB0cmln
Z2VyIGFuIGltbWVkaWF0ZSBzcHVyaW91cyBoYXJkd2FyZSByZWJvb3QKYXQgbm9ybWFsIG9wZXJh
dGluZyB0ZW1wZXJhdHVyZXMuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNo
aWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjI0LWE5LXRoZXJtYWwtdjgtMC1hMjlmNTRkOGM2YjlA
YW1sb2dpYy5jb20/cGFydD0yCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3Rz
LmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9saW51eC1hbWxvZ2ljCg==
