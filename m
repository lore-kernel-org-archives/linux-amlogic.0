Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05B74606A31A
	for <linux-amlogic@archiver.kernel.org>; Sat, 12 Dec 2026 20:56:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mTGxYk99;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CD/fScNQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=864wrGOyIIBXQPvEiw6Jhd4SEWJrI3hiNhnH5pWa9ag=; b=mTGxYk99UwYZfswPlUmcHfEy8I
	2tDMk/dXMqJpiaEUniJSUWp52gtkyia+oRw/lUDGyDGSMWP1zUSaOdH9BWbk8tGGEeVb9ojIs3//J
	GRAbDn+3BLHg+0V7HIFJ0Bb5HDqV0omtAU+Dw2NGCyTVUrCBpcbM0JuIcDKVIDc7hiVvOs/wvbOZn
	F/snrRr4z5GaEYxiCTb1z9EQmK8CHPMA3vTLfRqrH7zIUO5IG6uFlovuL2M+fI4SkxVcTLTvuUOZA
	7KFVR8p7hJ6GIw3JxTgMZOyq10bq4xucYn9lHb2L0otS0mI85+gIR4+MuQ0soK7Ln0xS4Ad6AfEin
	kW7MNKLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcU9G-00000003dlT-0Nv3;
	Sat, 12 Dec 2026 20:56:54 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcU9F-00000003dlN-0nC7
	for linux-amlogic@lists.infradead.org;
	Sat, 12 Dec 2026 20:56:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 929C860147;
	Sat, 12 Dec 2026 20:56:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC6961F00936;
	Sat, 12 Dec 2026 20:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797109012;
	bh=6+aqLyHW2X3T28/O6s/ukL49rc3hxPbJiP0MzLvQEPg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CD/fScNQl8xGBZjuUCHdG4XPV/7ZF5qPnfkDjcpdb2s2IuvzbcfN5viwwCeUkAWAD
	 uGZCUutY3U1MCEjZd9dnk2pfN3PQooVrY7P0lEuqix8SsBLs2Hetu0kh27rn/RDNfO
	 HA1JzMb5QydZUgwdw+hYwpEknpVriUeF/sFBDxrwiVVKXCzKNaKcn9em2rEkgMXGi0
	 60vAPdgDmHCEIscM0pYIRetrlNS5CmZST7sSbYMzJnjcGcsfu6hKmur+AdxFsiAwhq
	 g31GaT/Ukm2UDWKwCseDXzVS5fKY+TqivHd7dmdpe6dJDEQoU5HTRncOvw2ooVy9PU
	 mhXwVWpN+yS5w==
Message-ID: <sashiko-outbox-266004@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC/RFT v2 07/18] clk: meson: pll: avoid infinite
 recursion when rolling back rate
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261212-aml_pll_clock-v2-7-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-7-e23b60e8a3d8@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 20:56:51 +0000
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtMb3ddIGNsazogbWVzb246IHBsbDog
bWlzc2luZyBGaXhlcyB0cmFpbGVyIG9uIHJlY3Vyc2lvbiBidWcgZml4Ci0gW0xvd10gY2xrOiBt
ZXNvbjogcGxsOiBpbmNvbnNpc3RlbnQgcHJfd2Fybi9wcl9lcnIgYW5kIHNpbGVudCByb2xsYmFj
awogIGVycm9yCi0tCgpjb21taXQgYmNjNTQwMjdkNjNmNDFkN2JjODA4NzBmMDgwNzk0ZDQ2MTQ2
MWM2OQpBdXRob3I6IFJvbmFsZCBDbGF2ZWF1IDxsaW51eC1rZXJuZWwtZGV2QGFsaWVsLmZyPgoK
PiBjbGs6IG1lc29uOiBwbGw6IGF2b2lkIGluZmluaXRlIHJlY3Vyc2lvbiB3aGVuIHJvbGxpbmcg
YmFjayByYXRlCj4KPiBXaGVuIHRoZSBQTEwgZmFpbHMgdG8gbG9jayBhZnRlciBhIHJhdGUgY2hh
bmdlLCBtZXNvbl9jbGtfcGxsX3NldF9yYXRlKCkKPiB0cmllcyB0byByZXN0b3JlIHRoZSBvbGQg
cmF0ZSBieSBjYWxsaW5nIGl0c2VsZi4gSWYgdGhlIFBMTCBjYW5ub3QgbG9jawo+IG9uIHRoZSBv
bGQgcmF0ZSBlaXRoZXIsIHRoaXMgcmVjdXJzZXMgaW5kZWZpbml0ZWx5LCBhcyBub3RlZCBieSB0
aGUKPiBleGlzdGluZyBGSVhNRS4KPgo+IFJlbW92ZSB0aGUgcGFydCBvZiB0aGUgRklYTUUgYWJv
dXQgaW5maW5pdGUgcmVjdXJzaW9uCj4KPiBTaWduZWQtb2ZmLWJ5OiBSb25hbGQgQ2xhdmVhdSA8
bGludXgta2VybmVsLWRldkBhbGllbC5mcj4KCltTZXZlcml0eTogTG93XQpUaGlzIGZpeGVzIGFu
IGluZmluaXRlIHJlY3Vyc2lvbiBidWcgaW4gbWVzb25fY2xrX3BsbF9zZXRfcmF0ZSgpLiAgU2hv
dWxkCnRoaXMgaW5jbHVkZToKCiAgRml4ZXM6IDdhMjlhODY5NDM0ZSAoImNsazogbWVzb246IEFk
ZCBzdXBwb3J0IGZvciBNZXNvbiBjbG9jayBjb250cm9sbGVyIikKCj4gZGlmZiAtLWdpdCBhL2Ry
aXZlcnMvY2xrL21lc29uL2Nsay1wbGwuYyBiL2RyaXZlcnMvY2xrL21lc29uL2Nsay1wbGwuYwo+
IGluZGV4IDJjYWNhMzZmNzEwNTIuLjI3YmFmOWQyM2ZlZDQgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVy
cy9jbGsvbWVzb24vY2xrLXBsbC5jCj4gKysrIGIvZHJpdmVycy9jbGsvbWVzb24vY2xrLXBsbC5j
CgpbIC4uLiBdCgo+IEBAIC01MDEsMjAgKzUwMiwzMSBAQCBzdGF0aWMgaW50IG1lc29uX2Nsa19w
bGxfc2V0X3JhdGUoc3RydWN0IGNsa19odyAqaHcsIHVuc2lnbmVkIGxvbmcgcmF0ZSwKPiAgCj4g
IAlyZXQgPSBtZXNvbl9jbGtfcGxsX2VuYWJsZShodyk7Cj4gIAlpZiAocmV0KSB7Cj4gLQkJcHJf
d2FybigiJXM6IHBsbCAlcyBkaWRuJ3QgbG9jaywgdHJ5aW5nIHRvIHNldCBvbGQgcmF0ZSAlbHVc
biIsCj4gLQkJCV9fZnVuY19fLCBjbGtfaHdfZ2V0X25hbWUoaHcpLCBvbGRfcmF0ZSk7Cj4gLQkJ
LyoKPiAtCQkgKiBGSVhNRTogRG8gd2UgcmVhbGx5IG5lZWQvd2FudCB0aGlzIEhBQ0sgPwo+IC0J
CSAqIEl0IGxvb2tzIHVuc2FmZS4gd2hhdCBoYXBwZW5zIGlmIHRoZSBjbG9jayBnZXRzIGludG8g
YQo+IC0JCSAqIGJyb2tlbiBzdGF0ZSBhbmQgd2UgY2FuJ3QgbG9jayBiYWNrIG9uIHRoZSBvbGRf
cmF0ZSA/IExvb2tzCj4gLQkJICogbGlrZSBhbiBpbmZpbml0ZSByZWN1cnNpb24gaXMgcG9zc2li
bGUKPiAtCQkgKi8KPiAtCQltZXNvbl9jbGtfcGxsX3NldF9yYXRlKGh3LCBvbGRfcmF0ZSwgcGFy
ZW50X3JhdGUpOwo+ICsJCWlmICh0cnlfcm9sbGJhY2spCj4gKwkJCXByX3dhcm4oIiVzOiBwbGwg
JXMgZGlkbid0IGxvY2sgd2l0aCByYXRlICVsdVxuIiwKPiArCQkJCV9fZnVuY19fLCBjbGtfaHdf
Z2V0X25hbWUoaHcpLCByYXRlKTsKPiArCQllbHNlCj4gKwkJCXByX2VycigiJXM6IHBsbCAlcyBk
aWRuJ3QgbG9jayB3aXRoIHJhdGUgJWx1XG4iLAo+ICsJCQkJX19mdW5jX18sIGNsa19od19nZXRf
bmFtZShodyksIHJhdGUpOwo+ICsKPiArCQkvKiBGSVhNRTogRG8gd2UgcmVhbGx5IG5lZWQvd2Fu
dCB0aGlzIEhBQ0sgPyAqLwo+ICsJCWlmICh0cnlfcm9sbGJhY2sgJiYgb2xkX3JhdGUpIHsKPiAr
CQkJcHJfd2FybigiJXM6IHRyeWluZyB0byByZXN0b3JlIG9sZCByYXRlICVsdVxuIiwKPiArCQkJ
CV9fZnVuY19fLCBvbGRfcmF0ZSk7Cj4gKwkJCV9fbWVzb25fY2xrX3BsbF9zZXRfcmF0ZShodywg
b2xkX3JhdGUsIHBhcmVudF9yYXRlLAo+ICsJCQkJCQkgZmFsc2UpOwo+ICsJCX0KPiAgCX0KCltT
ZXZlcml0eTogTG93XQpTaG91bGQgdGhlIHByX3dhcm4vcHJfZXJyIGNoZWNrIG1hdGNoIHRoZSBy
b2xsYmFjayBjb25kaXRpb24KKHRyeV9yb2xsYmFjayAmJiBvbGRfcmF0ZSk/ICBXaGVuIHRyeV9y
b2xsYmFjayBpcyB0cnVlIGFuZCBvbGRfcmF0ZSBpcyAwLAp0aGlzIGxvZ3MgcHJfd2Fybiwgc2tp
cHMgdGhlIHJvbGxiYWNrLCBhbmQgcmV0dXJucyAtRUlPIHdpdGhvdXQgbG9nZ2luZwpwcl9lcnIu
CgpUaGUgcmVjdXJzaXZlIF9fbWVzb25fY2xrX3BsbF9zZXRfcmF0ZSgpIHJldHVybiB2YWx1ZSBp
cyBhbHNvIGlnbm9yZWQuCklmIG1lc29uX2Nsa19nZXRfcGxsX211bHQoKSByZXR1cm5zIC1FSU5W
QUwgZHVyaW5nIHJvbGxiYWNrIChmb3IgZXhhbXBsZSwKd2hlbiBhIHRhYmxlLWJhc2VkIHJvdW5k
LWRvd24gUExMIGhhZCBvbGRfcmF0ZSBiZWxvdyBpdHMgbG93ZXN0IGVudHJ5KSwKdGhlIGZhaWxl
ZCBtdWx0aXBsaWVyIHN0YXlzIHByb2dyYW1tZWQgd2l0aCBubyBwcl9lcnIgbG9nZ2VkLgoKLS0g
ClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2
MTIxMi1hbWxfcGxsX2Nsb2NrLXYyLTAtZTIzYjYwZThhM2Q4QGFsaWVsLmZyP3BhcnQ9NwoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dp
YyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
