Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB66606A32D
	for <linux-amlogic@archiver.kernel.org>; Thu, 10 Dec 2026 11:44:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rg1RR5QR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=En2DQJVK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kR9exeamSUPOg4SmhT3cBHD89CT6CGiap/DcJJugzLs=; b=rg1RR5QRHrh5KwTY+XWVacq+SO
	X7BaxNaE6li+k8JOwORodScvQKOvZG4qp03mDrup52RFa4dqovkLmHXuIDw3ob+FOJZA7JJzUQeI5
	KbsslIoek0wXSPkHMFeimLKl72eDQejpJEfA/z898kgN0ReMwDRTyWy3ljH/h/kYeCP+ZR4XGPAVN
	uWHJEamDKtq6kwz1xI02ux1paczM93Stb2wrhFyibe6ONYxm9PnSdjF0n8FSl8pefbbyDROZv3Ez2
	6MxtQL0IJbgYiCR611s3dk+xau0l0Rt0NWoC+a2JxOERhVTs8hT6LwtSpI8MEczkwFuoFDXmme62m
	RuBzhJGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcZ7-0000000EpYA-2cGw;
	Thu, 10 Dec 2026 11:44:01 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcZ6-0000000EpXt-0IKU
	for linux-amlogic@lists.infradead.org;
	Thu, 10 Dec 2026 11:44:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CEE0040571;
	Thu, 10 Dec 2026 11:43:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F68A1F0092B;
	Thu, 10 Dec 2026 11:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903039;
	bh=TJQn/ki1eoa5eJcqap6oUDHGTMkmDbcKgDM+d6bdod0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=En2DQJVK60BeSuXc6g/NcVleL+erl5Uk4711VzFOezmwHy8ygKcx9wLuhXUDWDysR
	 RBLt8VfJsOe25NI0nMqhkCIcKt0QFHYxuaz04zYpcXEEakAmMSIUhpUGGL4KIF5USt
	 PvzU1F9RDSkovNB4/GrdG57NDBYLqB23lzSiEhn5UTqLjHmuqQG+tjLJHA1dVtwtb/
	 Ul6qcPb0Wl+nvA9wbL+fGwCw/+uXs6wewL/+Q8Ysbz4ZHEay2rcOaAidtyekOOdf2c
	 MDoXwCPC3RAyClmFYP+4pts8mILjXM/pjTuJibZnIvzDlmqQMUj4ziZfNbhnn/3FM6
	 4ukbJZ7La4vqQ==
Message-ID: <sashiko-outbox-260935@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 07/14] clk: meson: c3: Model the PLL pre-divider
 as a divider clock
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261210-meson_refactor_n-v4-7-c9c808b4a7ad@amlogic.com>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-7-c9c808b4a7ad@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 11:43:59 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gY2xrOiBtZXNvbjogYzM6
IDEtZW50cnkgcHJlZGl2IHRhYmxlIHJlcG9ydHMgbj49MiBhcyAwIEh6IGFuZAogIGRyb3BzIG4+
MQotLQoKY29tbWl0IGViNmE0ZDYxMDg4NzI3MDhjMDE3OTMyYWYxYTI4OWVjZjgyNmQwOTgKQXV0
aG9yOiBKaWFuIEh1IDxqaWFuLmh1QGFtbG9naWMuY29tPgoKY2xrOiBtZXNvbjogYzM6IE1vZGVs
IHRoZSBQTEwgcHJlLWRpdmlkZXIgYXMgYSBkaXZpZGVyIGNsb2NrCgpUaGlzIGNvbW1pdCByZW1v
dmVzIHRoZSBkZWRpY2F0ZWQgbiBwYXJhbWV0ZXIgZnJvbSB0aGUgQzMgR1AwLCBISUZJLCBhbmQK
TUNMSyBQTEwgRENPcyBhbmQgbW9kZWxzIGVhY2ggcHJlLWRpdmlkZXIgYXMgYSBzZXBhcmF0ZSBk
aXZpZGVyIGNsb2NrLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9jbGsvbWVzb24vYzMtcGxsLmMg
Yi9kcml2ZXJzL2Nsay9tZXNvbi9jMy1wbGwuYwo+IGluZGV4IGRkMDQ3ZDE3NDg4YzEuLmQxZjUz
ZjFjN2M5ODEgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9jbGsvbWVzb24vYzMtcGxsLmMKPiArKysg
Yi9kcml2ZXJzL2Nsay9tZXNvbi9jMy1wbGwuYwo+IEBAIC0yMzAsNiArMjMwLDMwIEBAIHN0YXRp
YyBzdHJ1Y3QgY2xrX3JlZ21hcCBjM19mY2xrX2RpdjcgPSB7Cj4gIAl9LAo+ICB9Owo+ICAKPiAr
LyogRm9yY2UgdGhlIHByZS1kaXZpZGVyIGF0IDEgdG8gbWluaW1pemUgUExMIGppdHRlciAqLwo+
ICtzdGF0aWMgY29uc3Qgc3RydWN0IGNsa19kaXZfdGFibGUgYzNfcGxsX3ByZWRpdl9kaXZfdGFi
bGVbXSA9IHsKPiArCXsgLnZhbCA9IDEsIC5kaXYgPSAxIH0sCj4gKwl7IC8qIHNlbnRpbmVsICov
IH0KPiArfTsKPiArCj4gK3N0YXRpYyBzdHJ1Y3QgY2xrX3JlZ21hcCBjM19ncDBfcHJlZGl2ID0g
ewo+ICsJLmRhdGEgPSAmKHN0cnVjdCBjbGtfcmVnbWFwX2Rpdl9kYXRhKSB7Cj4gKwkJLm9mZnNl
dCA9IEFOQUNUUkxfR1AwUExMX0NUUkwwLAo+ICsJCS5zaGlmdAk9IDEwLAo+ICsJCS53aWR0aAk9
IDUsCj4gKwkJLnRhYmxlCT0gYzNfcGxsX3ByZWRpdl9kaXZfdGFibGUsCj4gKwkJLmZsYWdzID0g
Q0xLX0RJVklERVJfSU5WQUxJRF9aRVJPLAo+ICsJfSwKPiArCS5ody5pbml0ID0gJihzdHJ1Y3Qg
Y2xrX2luaXRfZGF0YSkgewo+ICsJCS5uYW1lID0gImdwMF9wcmVkaXYiLAo+ICsJCS5vcHMgPSAm
Y2xrX3JlZ21hcF9kaXZpZGVyX29wcywKPiArCQkucGFyZW50X2RhdGEgPSAmKGNvbnN0IHN0cnVj
dCBjbGtfcGFyZW50X2RhdGEpIHsKPiArCQkJLmZ3X25hbWUgPSAidG9wIiwKPiArCQl9LAo+ICsJ
CS5udW1fcGFyZW50cyA9IDEsCj4gKwl9LAo+ICt9OwoKW1NldmVyaXR5OiBNZWRpdW1dCkNhbiBj
M19wbGxfcHJlZGl2X2Rpdl90YWJsZSB3aXRoIENMS19ESVZJREVSX0lOVkFMSURfWkVSTyBjYXVz
ZSB2YWxpZApoYXJkd2FyZSBwcmUtZGl2aWRlciB2YWx1ZXMgdG8gYmUgcmVwb3J0ZWQgYXMgMCBI
ej8KCkluIGRpdmlkZXJfcmVjYWxjX3JhdGUoKSwgX2dldF90YWJsZV9kaXYoKSByZXR1cm5zIDAg
Zm9yIGFueSByZWdpc3RlciB2YWx1ZQphYnNlbnQgZnJvbSBjM19wbGxfcHJlZGl2X2Rpdl90YWJs
ZSwgbm90IG9ubHkgMC4gIElmIHRoZSBib290bG9hZGVyIGxlYXZlcwpuIGluIDIuLjMxIG9uIGMz
X2dwMF9wcmVkaXYsIGMzX2hpZmlfcHJlZGl2LCBvciBjM19tY2xrX3ByZWRpdiwgdGhlIFBMTApy
ZXBvcnRzIDAgSHogdW50aWwgY2xrX3NldF9yYXRlKCkgcmV3cml0ZXMgaXQgdG8gMS4KClByZXZp
b3VzbHksIG1lc29uX2Nsa19wbGxfcmVjYWxjX3JhdGUoKSByZXR1cm5lZCAwIG9ubHkgd2hlbiBu
ID09IDAuCkZvcmNpbmcgdGhlIHByZS1kaXZpZGVyIHRvIDEgYWxzbyBkcm9wcyBwcmV2aW91c2x5
IHJlYWNoYWJsZSBuID0gMiBhbmQKbiA9IDMgcmF0aW9zIG9uIHRoZSBpbnRlZ2VyLW9ubHkgYzNf
bWNsa19wbGxfZGNvICh3aGljaCBoYXMgbm8gZnJhY3Rpb25hbApkaXZpZGVyKSwgYSBiZWhhdmlv
cmFsIGNoYW5nZSBub3QgbWVudGlvbmVkIGluIHRoZSBjb21taXQgbWVzc2FnZS4KCi0tIApTYXNo
aWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTAt
bWVzb25fcmVmYWN0b3Jfbi12NC0wLWM5YzgwOGI0YTdhZEBhbWxvZ2ljLmNvbT9wYXJ0PTcKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9n
aWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8v
bGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
