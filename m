Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C344606A31A
	for <linux-amlogic@archiver.kernel.org>; Sat, 12 Dec 2026 11:09:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zpN/bi85;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RxBO/HmJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=av5rcXskunhP0q/SuIBBd5OJwBuqholh4KxdTWqNQyk=; b=zpN/bi858sz/GN7+1nvMFBElnM
	HKFld+W506FVlNa08mZI6C6u6oEIUHMWSczI5YAbveA5faDyVQPZzuPilSAgV8uyxJUOMT8JQnGAH
	SI2UWvvlDr3ztlfj5DsScN0DsCiHwAUV8lSdWRNO4ExjYg+R6++gumvcYJj0532k3eMh8/TjD2+eV
	6WJKdx91qRsMx7CjzkOZWgBWtaPtR4MgdbSFKY23O2hJYICTcuw7Ct9spaaAnSpyNwRatHGLBG+Q8
	ovwxlrmFmSzqXmgCm5A3e324a7uYbkz6pOR3tc5Q/qZDvDqD/q2gry0y8+txcr/5NYNgVjj2D7oD1
	rMGZevkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKyx-00000002vkf-2U9u;
	Sat, 12 Dec 2026 11:09:39 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKyw-00000002vkO-2lv9;
	Sat, 12 Dec 2026 11:09:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B68EA61B5D;
	Sat, 12 Dec 2026 11:09:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BE5A1F01564;
	Sat, 12 Dec 2026 11:09:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797073777;
	bh=Z+pYJzWwgFh/V7dr85eaDx66fyQiBotW0j1EhDZ0r4s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RxBO/HmJO+kZk4o0gCW/UocW4UcgO4eqBFQeSJrd54R9AZV1wVOXftkuq2/IQa2kP
	 RZiIWfKk40w+lQJrJGMmghN9VQYRZqPn8QJfIW2yGpQHbTbjhVU5J0mjDJRBMO1cEt
	 1mTPDS1wvtlsoPiPLOA0lU4mx679KlUJOSE+RN9ncRrrklBnTaxyIpGncvoLjJUDrJ
	 HMQCYWeNLC9rUPz4+aLqyStFDC1roMgMOv1T749PH33ao22hrOYJSN4Ve49UMfJXqj
	 jaYHsPbEhQve/cgl/umTS3meo1p5gc9Hj82xdbxxnz8oSnhULAFr5dqm7erqVcbiSK
	 SC4R+9c1ODm0A==
Message-ID: <sashiko-outbox-265466@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/9] usb: host: xhci-plat: add Amlogic T7 support
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261212103055.170862-5-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
 <20261212103055.170862-5-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 11:09:36 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIHVzYjogeGhjaS1wbGF0
OiB1bmNvbmRpdGlvbmFsIGhvc3QtbW9kZSBiaW5kIHRvIGR1YWwtcm9sZQogIGFtbG9naWMsdDct
dXNiCi0gW01lZGl1bV0gdXNiOiBob3N0OiB4aGNpLXBsYXQ6IG9taXQgWEhDSV9SRVNFVF9PTl9S
RVNVTUUgZm9yCiAgcG93ZXItZ2F0ZWQgQW1sb2dpYyBUNwotLQoKY29tbWl0IDQyM2Q5ZTJhZGZl
M2ZiYWY1ZTAyNTVlNTBlZmY3ZDExN2Q2MTgyMmQKQXV0aG9yOiBMdWNhcyBUYW51cmUgPHRhbnVy
ZUBsaW51eC5jb20+Cgp1c2I6IGhvc3Q6IHhoY2ktcGxhdDogYWRkIEFtbG9naWMgVDcgc3VwcG9y
dAoKVGhpcyBjb21taXQgYWRkcyB0aGUgYW1sb2dpYyx0Ny11c2IgY29tcGF0aWJsZSBzdHJpbmcg
YW5kIHBsYXRmb3JtIHF1aXJrcwp3aXRoIFhIQ0lfTk9fNjRCSVRfU1VQUE9SVCB0byB4aGNpLXBs
YXQuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3VzYi9ob3N0L3hoY2ktcGxhdC5jIGIvZHJpdmVy
cy91c2IvaG9zdC94aGNpLXBsYXQuYwo+IGluZGV4IDk0YWI0NWMxMGMxNjguLjRhNTA2NTE5M2Uz
OTAgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy91c2IvaG9zdC94aGNpLXBsYXQuYwo+ICsrKyBiL2Ry
aXZlcnMvdXNiL2hvc3QveGhjaS1wbGF0LmMKPiBAQCAtMTIxLDYgKzEyMSwxMCBAQCBzdGF0aWMg
Y29uc3Qgc3RydWN0IHhoY2lfcGxhdF9wcml2IHhoY2lfcGxhdF9tYXJ2ZWxsX2FybWFkYTM3MDAg
PSB7Cj4gIAkucXVpcmtzID0gWEhDSV9SRVNFVF9PTl9SRVNVTUUsCj4gIH07Cj4gIAo+ICtzdGF0
aWMgY29uc3Qgc3RydWN0IHhoY2lfcGxhdF9wcml2IHhoY2lfcGxhdF9hbWxvZ2ljX3Q3ID0gewo+
ICsJLnF1aXJrcyA9IFhIQ0lfTk9fNjRCSVRfU1VQUE9SVCwKPiArfTsKPiArCj4gIHN0YXRpYyBj
b25zdCBzdHJ1Y3QgeGhjaV9wbGF0X3ByaXYgeGhjaV9wbGF0X2JyY20gPSB7Cj4gIAkucXVpcmtz
ID0gWEhDSV9SRVNFVF9PTl9SRVNVTUUgfCBYSENJX1NVU1BFTkRfUkVTVU1FX0NMS1MsCj4gIH07
CgpbU2V2ZXJpdHk6IE1lZGl1bV0KU2hvdWxkIHhoY2lfcGxhdF9hbWxvZ2ljX3Q3IGFsc28gc2V0
IFhIQ0lfUkVTRVRfT05fUkVTVU1FPwoKVDdfVVNCX0NPTUIgaXMgcmVnaXN0ZXJlZCB3aXRoIGZs
YWdzIDAgaW4gbWVzb24tc2VjdXJlLXB3cmMuYywgc28KZ2VucGRfZmluaXNoX3N1c3BlbmQoKSBw
b3dlcnMgb2ZmIHRoZSBVU0IgcG93ZXIgZG9tYWluIG9uIHN5c3RlbSBzdXNwZW5kLgpPbiByZXN1
bWUsIHhoY2lfcGxhdF9yZXN1bWVfY29tbW9uKCkgY2FsbHMgeGhjaV9yZXN1bWUoKSB3aXRoIHBv
d2VyX2xvc3QKYW5kIHByaXYtPnBvd2VyX2xvc3QgYm90aCBmYWxzZS4KCldpdGhvdXQgWEhDSV9S
RVNFVF9PTl9SRVNVTUUsIHhoY2lfcmVzdW1lKCkgcnVucyB0aGUgc3RhdGUtaW50YWN0IENNRF9D
UlMKcmVzdG9yZSBzZXF1ZW5jZSBvbiBhIHBvd2VyLWN5Y2xlZCBjb250cm9sbGVyIGluc3RlYWQg
b2YgcmVzZXR0aW5nIGl0LCB3aGljaApjYW4gY2F1c2UgcmVzdW1lIHRpbWVvdXRzIG9yIGxlYXZl
IHRoZSBob3N0IGNvbnRyb2xsZXIgdW5yZXNwb25zaXZlLgoKT21pdHRpbmcgWEhDSV9SRVNFVF9P
Tl9SRVNVTUUgYWxzbyBjYXVzZXMgeGhjaV9hbGxvY19kZXYoKSB0byBza2lwCnBtX3J1bnRpbWVf
Z2V0X25vcmVzdW1lKCksIGxldHRpbmcgcnVudGltZSBzdXNwZW5kIHBvd2VyIG9mZiBUN19VU0Jf
Q09NQgp3aGlsZSBVU0IgZGV2aWNlcyByZW1haW4gYXR0YWNoZWQgd2hlbiBwb3dlci9jb250cm9s
PWF1dG8gaXMgZW5hYmxlZC4KCj4gQEAgLTE0OCw2ICsxNTIsOSBAQCBzdGF0aWMgY29uc3Qgc3Ry
dWN0IG9mX2RldmljZV9pZCB1c2JfeGhjaV9vZl9tYXRjaFtdID0gewo+ICAJfSwgewo+ICAJCS5j
b21wYXRpYmxlID0gImJyY20sYmNtNzQ0NS14aGNpIiwKPiAgCQkuZGF0YSA9ICZ4aGNpX3BsYXRf
YnJjbSwKPiArCX0sIHsKPiArCQkuY29tcGF0aWJsZSA9ICJhbWxvZ2ljLHQ3LXVzYiIsCj4gKwkJ
LmRhdGEgPSAmeGhjaV9wbGF0X2FtbG9naWNfdDcsCj4gIAl9LAo+ICAJe30sCj4gIH07CgpbU2V2
ZXJpdHk6IE1lZGl1bV0KQ2FuIHhoY2ktcGxhdCBiaW5kIGFuZCBkcml2ZSBWQlVTIHdoZW4gdGhl
IGRldmljZSB0cmVlIGNvbmZpZ3VyZXMKYW1sb2dpYyx0Ny11c2Igd2l0aCBkcl9tb2RlID0gInBl
cmlwaGVyYWwiPwoKRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3VzYi9hbWxvZ2lj
LHQ3LXVzYi55YW1sIGRlZmluZXMgdGhpcwpjb21wYXRpYmxlIGFzIGEgZHVhbC1yb2xlIGNvbnRy
b2xsZXIgcmVmZXJlbmNpbmcgdXNiLWRyZC55YW1sIywgYWxsb3dpbmcKaG9zdCwgcGVyaXBoZXJh
bCwgb3Igb3RnIChkZWZhdWx0KS4gIE5laXRoZXIgeGhjaV9nZW5lcmljX3BsYXRfcHJvYmUoKSBu
b3IKeGhjaV9wbGF0X3Byb2JlKCkgY2hlY2tzIHVzYl9nZXRfZHJfbW9kZSgpIGJlZm9yZSBjYWxs
aW5nIHVzYl9hZGRfaGNkKCkuCgpEdXJpbmcgdXNiX2FkZF9oY2QoKSwgdXNiX3BoeV9yb290aHVi
X2luaXQoKSAtPiBwaHlfbWVzb25fZzEyYV91c2IyX2luaXQoKQotPiBwaHlfbWVzb25fdDdfdXNi
Ml9wb3J0X2luaXQoKSB1bmNvbmRpdGlvbmFsbHkgc2V0cyBVMlBfUjBfSE9TVF9ERVZJQ0UgfApV
MlBfUjBfSURfUFVMTFVQIHwgVTJQX1IwX0RSVl9WQlVTLCBmb3JjaW5nIGhvc3QgbW9kZSBhbmQg
ZHJpdmluZyBWQlVTIG9uIGEKcGVyaXBoZXJhbCBwb3J0LCB3aGljaCByaXNrcyBWQlVTIGNvbnRl
bnRpb24gd2l0aCBhbiB1cHN0cmVhbSBob3N0LgoKVmFsaWRhdGluZyB1c2JfZ2V0X2RyX21vZGUo
KSBiZWZvcmUgdXNiX2FkZF9oY2QoKSAocHJpdi0+aW5pdF9xdWlyayBydW5zCmFmdGVyIFBIWSBp
bml0KSBvciBtYXRjaGluZyBhbWxvZ2ljLHQ3LXVzYiBpbiBhIGRlZGljYXRlZCBEUkQgZHJpdmVy
IHdvdWxkCmF2b2lkIGJpbmRpbmcgaG9zdCBtb2RlIHRvIHVuc3VwcG9ydGVkIHJvbGVzLgoKLS0g
ClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2
MTIxMjEwMzA1NS4xNzA4NjItMS10YW51cmVAbGludXguY29tP3BhcnQ9NAoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5n
IGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
