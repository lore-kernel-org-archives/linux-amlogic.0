Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D6EE606A331
	for <linux-amlogic@archiver.kernel.org>; Thu, 10 Dec 2026 11:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dd6rWKdT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gC1vHFeP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=x2a3ZtRselnzxx4TbM7cXi9dfOOJ5pOQ0DMIt2L911s=; b=dd6rWKdTIhS/G1qPKOwNiKBR/a
	u6lw/1mnkJXWmX7hvkZIl/YFKALSonKpgzECVDui4ZOBGUGuaHkVhMCnwFSxoVZTVrTi5hLs853Jh
	hpmoWqFBGKPLxsHC/EENX9p0oav7WGLYg5qSDDHl0VKqP4ro5FTlAkE/2MUUlLvG7u+EUQUPecdmG
	JIy/V5Aovex3B/bk86MdK7Dp3hLW26flC5EN0Sf5Uhlio0KsDMrzB8IsWRJusSShyAg1+N3/qUzt8
	T/INmiRTkYVfLG82fE9oIIzyBC3aVMtJmOk90lZ4xPNBhdEU2dtk3LU6UGcN4S6yUToummiQo48aH
	MKlBQxXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbciJ-0000000Er22-31NN;
	Thu, 10 Dec 2026 11:53:31 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbciC-0000000Eqw3-0a6K
	for linux-amlogic@lists.infradead.org;
	Thu, 10 Dec 2026 11:53:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DDE2441F4C;
	Thu, 10 Dec 2026 11:53:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0B1E1F00936;
	Thu, 10 Dec 2026 11:53:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903603;
	bh=8rqFxLVVN+iRBP0hAIhiOYfc1gTqvrEiZI6wOENi43o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gC1vHFePFimI4aqJjS/8u47TdjFJnqbQhU3aObO+zIrYEKOIgF4T8wl8cAZNhakoI
	 LT0zdqoHkfD8Y8XGuqylqjNqJLSo/Cmk6OXHXMzHLil8aatZJuFsC6etsKpArjkmu4
	 ifIQwlktlUR97Z1WglSj5jyHUDpZSfhkIK7FudmdlzEJM5T0QlT3ahvARkj6VpER9z
	 a/XXyI8UPrKhOasJDCttGkSVSnSEYry6Q+wtly3yHrfEmYhxXrQpr+a7wPBmnXN3Pb
	 LOK+NBPtkQeZF2e7onHlD5IeF5Gttm3bHhD+oyswrzTIembHazKyzp/wnSr7IKKpR9
	 aCpLbBzt2VvXQ==
Message-ID: <sashiko-outbox-260953@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 10/14] clk: meson: meson8: Model the PLL
 pre-divider as a divider clock
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261210-meson_refactor_n-v4-10-c9c808b4a7ad@amlogic.com>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-10-c9c808b4a7ad@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 11:53:21 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gY2xrOiBtZXNvbjogbWVz
b244Yjogc2luZ2xlLWVudHJ5IHByZWRpdiB0YWJsZXMgcmVwb3J0IDAgSHoKICBmb3IgdmFsaWQg
TgotLQoKY29tbWl0IDdiMzdiNzUwYThhNzAwNzkxMDdlMTU3MzA2NjAzOGJlYzcxNmNkNjQKQXV0
aG9yOiBKaWFuIEh1IDxqaWFuLmh1QGFtbG9naWMuY29tPgoKY2xrOiBtZXNvbjogbWVzb244OiBN
b2RlbCB0aGUgUExMIHByZS1kaXZpZGVyIGFzIGEgZGl2aWRlciBjbG9jawoKVGhpcyBjb21taXQg
cmVwbGFjZXMgdGhlIGVtYmVkZGVkIG4gcHJlLWRpdmlkZXIgcGFyYW1ldGVyIGluIHRoZSBNZXNv
bjgsCk1lc29uOGIsIGFuZCBNZXNvbjhtMiBQTEwgRENPIGNsb2NrcyB3aXRoIHNlcGFyYXRlIGRp
dmlkZXIgY2xvY2tzIHdpcmVkCmFzIHRoZWlyIHBhcmVudHMsIGFuZCB1cGRhdGVzIHRoZSBHUCBQ
TEwgcGFyYW1ldGVyIHRhYmxlIGFjY29yZGluZ2x5LgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9j
bGsvbWVzb24vbWVzb244Yi5jIGIvZHJpdmVycy9jbGsvbWVzb24vbWVzb244Yi5jCj4gaW5kZXgg
YmMwMjljNmFiNjIyZC4uNDE5MTllOTUwYTBiYyAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL2Nsay9t
ZXNvbi9tZXNvbjhiLmMKPiArKysgYi9kcml2ZXJzL2Nsay9tZXNvbi9tZXNvbjhiLmMKClsgLi4u
IF0KCj4gQEAgLTE4NSwxNyArMjAxLDQyIEBAIHN0YXRpYyBzdHJ1Y3QgY2xrX3JlZ21hcCBtZXNv
bjhiX2ZpeGVkX3BsbCA9IHsKPiAgCX0sCj4gIH07Cj4gIAo+ICsvKiBGb3JjZSB0aGUgcHJlLWRp
dmlkZXIgYXQgMSB0byBtaW5pbWl6ZSBQTEwgaml0dGVyICovCj4gK3N0YXRpYyBjb25zdCBzdHJ1
Y3QgY2xrX2Rpdl90YWJsZSBtZXNvbjhiX3BsbF9wcmVkaXZfZGl2X3RhYmxlW10gPSB7Cj4gKwl7
IC52YWwgPSAxLCAuZGl2ID0gMSB9LAo+ICsJeyAvKiBzZW50aW5lbCAqLyB9Cj4gK307Cj4gKwo+
ICtzdGF0aWMgc3RydWN0IGNsa19yZWdtYXAgbWVzb244Yl9oZG1pX3ByZWRpdiA9IHsKPiArCS5k
YXRhID0gJihzdHJ1Y3QgY2xrX3JlZ21hcF9kaXZfZGF0YSl7Cj4gKwkJLm9mZnNldCA9IEhISV9W
SURfUExMX0NOVEwsCj4gKwkJLnNoaWZ0CT0gMTAsCj4gKwkJLndpZHRoCT0gNSwKPiArCQkudGFi
bGUJPSBtZXNvbjhiX3BsbF9wcmVkaXZfZGl2X3RhYmxlLAo+ICsJCS5mbGFncwk9IENMS19ESVZJ
REVSX0lOVkFMSURfWkVSTywKPiArCX0sCgpbU2V2ZXJpdHk6IE1lZGl1bV0KQ2FuIHRoaXMgc2lu
Z2xlLWVudHJ5IGRpdmlkZXIgdGFibGUgY29tYmluZWQgd2l0aCBDTEtfRElWSURFUl9JTlZBTElE
X1pFUk8KY2F1c2UgZGl2aWRlcl9yZWNhbGNfcmF0ZSgpIHRvIHJlcG9ydCAwIEh6IGZvciB2YWxp
ZCBib290LXRpbWUgcHJlLWRpdmlkZXIKc2V0dGluZ3M/CgpQcmV2aW91c2x5LCBtZXNvbl9jbGtf
cGxsX3JlY2FsY19yYXRlKCkgZGl2aWRlZCBieSBhbnkgbm9uLXplcm8gNS1iaXQgbgp2YWx1ZSAo
MS4uMzEpLiAgV2l0aCBhIHRhYmxlLWJhY2tlZCBkaXZpZGVyLCBfZ2V0X3RhYmxlX2RpdigpIHJl
dHVybnMgMApmb3IgYW55IHJlZ2lzdGVyIHZhbHVlIG5vdCBpbiB0aGUgdGFibGUsIHdoaWNoIGRp
dmlkZXJfcmVjYWxjX3JhdGUoKQpjb252ZXJ0cyB0byAwIEh6IHdoZW4gQ0xLX0RJVklERVJfSU5W
QUxJRF9aRVJPIGlzIHNldC4KCklmIHRoZSBib290bG9hZGVyIGxlYXZlcyBIRE1JIFBMTCwgU1lT
IFBMTCAobWVzb244Yl9zeXNfcHJlZGl2KSwgb3IgR1AgUExMCihtZXNvbjhtMl9ncF9wcmVkaXYg
d2l0aCBtZXNvbjhiX2dwX3ByZWRpdl9kaXZfdGFibGUpIHVzaW5nIGFueSBvdGhlcgp2YWxpZCBw
cmUtZGl2aWRlciB2YWx1ZSwgdGhlIHByZS1kaXZpZGVyLCBQTEwsIGFuZCBkb3duc3RyZWFtIGNs
b2NrcyB3aWxsCnJlcG9ydCAwIEh6IHVudGlsIHJlcHJvZ3JhbW1lZC4KCi0tIApTYXNoaWtvIEFJ
IHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTAtbWVzb25f
cmVmYWN0b3Jfbi12NC0wLWM5YzgwOGI0YTdhZEBhbWxvZ2ljLmNvbT9wYXJ0PTEwCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1h
aWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
