Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6BA0606A31A
	for <linux-amlogic@archiver.kernel.org>; Sat, 12 Dec 2026 20:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DJjZ85S9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tj2+PbA7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dgEi8FjgAYXRBJWBhbpjL2aTGhJwsXvYBNKImiifxPc=; b=DJjZ85S9Z6xfVvPfeFhp7LH7Ne
	K9EJ9a9BmPukXXjrp7k2LdyMwBbpKUxh55fQIfC36rlD0cwoWCe68l0euG258ExslDu95eAyVoR5n
	vu7yYmYgMsNKSFMgZgg+Nhi7jaHIY0Pv5/Tr1OZvV6UU1IEDrwHAo+sXYLCIBsQ+jYuEIv/pGV3R4
	iqwHfzDE0MaDEAK55T+lGaFcTt0THmOnOzlwrvWelT7SYqq0fHUPZe49Ec0ZlnrKFXADS4YZ4D3NQ
	fopZNg/Iovd0lqLm2g1T4sD3PQpK0Bw0ncq642O+dRtc4VItApZQeMBKor5cjSquubl/5ePXBEWnK
	bXHoY9RA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcU53-00000003dcM-2Qqv;
	Sat, 12 Dec 2026 20:52:33 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcU51-00000003dcF-2bBB
	for linux-amlogic@lists.infradead.org;
	Sat, 12 Dec 2026 20:52:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9CE246022B;
	Sat, 12 Dec 2026 20:52:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 062961F01562;
	Sat, 12 Dec 2026 20:52:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797108750;
	bh=TtlrPOKh/2bJVBM6eQ88i3Nv42Lxxy5aWzD7KEZ0T68=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tj2+PbA7GtxotnM5lqNGHstgNIKYZJv74EcsMbwByS8ldGnC+8GsBphGxpNIUSQFe
	 pM/ke1FjkL/3e6DVzqSAIfUPeYcIpCSWElGwyR9Xz8CTFXhoi4xuP5LowBPzUHd9mU
	 3FeTWC61G3vB1HFhFQZTSPVCuRJDtNgaW2XC0qMQ0dSRnTSyZbdD71gBMafkuNKi9x
	 JmqpTYzICWd0Emonf0Zh71y/9bck3yQjOShnWSgwcj6+6uNT6fONbroseyOmZ5KbP2
	 dLgQBO5G28qrgCotcWmvwE842xzWONpdz8QTQAsiXav6ZCEo3YO0qpdUg820jYtpJl
	 M0caFU/YGDAlA==
Message-ID: <sashiko-outbox-266000@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC/RFT v2 02/18] clk: meson: pll: add support for
 fractional mode enable bit
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261212-aml_pll_clock-v2-2-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-2-e23b60e8a3d8@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 20:52:29 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gY2xrOiBtZXNvbjogcGxs
OiBtZXNvbl9jbGtfcGxsX3JlY2FsY19yYXRlKCkgaWdub3JlcwogIGZyYWNfbW9kZSBlbmFibGUg
Yml0Ci0tCgpjb21taXQgYWU2OGViMDZiNmFmZDYwZmY5YTUxYTQ4YTM2OGZmNzQzMDFlODgwNwpB
dXRob3I6IFJvbmFsZCBDbGF2ZWF1IDxsaW51eC1rZXJuZWwtZGV2QGFsaWVsLmZyPgoKY2xrOiBt
ZXNvbjogcGxsOiBhZGQgc3VwcG9ydCBmb3IgZnJhY3Rpb25hbCBtb2RlIGVuYWJsZSBiaXQKClRo
aXMgY29tbWl0IGFkZHMgYSBmcmFjX21vZGUgcGFyYW1ldGVyIHRvIHN0cnVjdCBtZXNvbl9jbGtf
cGxsX2RhdGEgYW5kCnVwZGF0ZXMgbWVzb25fY2xrX3BsbF9zZXRfcmF0ZSgpIHRvIHNldCBvciBj
bGVhciBpdCBiYXNlZCBvbiB3aGV0aGVyIHRoZQpjYWxjdWxhdGVkIGZyYWMgdmFsdWUgaXMgbm9u
LXplcm8uCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2Nsay9tZXNvbi9jbGstcGxsLmMgYi9kcml2
ZXJzL2Nsay9tZXNvbi9jbGstcGxsLmMKPiBpbmRleCBjN2VmODRjOGEyM2Y3Li4yY2FjYTM2Zjcx
MDUyIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvY2xrL21lc29uL2Nsay1wbGwuYwo+ICsrKyBiL2Ry
aXZlcnMvY2xrL21lc29uL2Nsay1wbGwuYwo+IEBAIC00OTAsNiArNDkwLDkgQEAgc3RhdGljIGlu
dCBtZXNvbl9jbGtfcGxsX3NldF9yYXRlKHN0cnVjdCBjbGtfaHcgKmh3LCB1bnNpZ25lZCBsb25n
IHJhdGUsCj4gIAlpZiAoTUVTT05fUEFSTV9BUFBMSUNBQkxFKCZwbGwtPmZyYWMpKSB7Cj4gIAkJ
ZnJhYyA9IF9fcGxsX3BhcmFtc193aXRoX2ZyYWMocmF0ZSwgcGFyZW50X3JhdGUsIG0sIHBsbCk7
Cj4gIAkJbWVzb25fcGFybV93cml0ZShjbGstPm1hcCwgJnBsbC0+ZnJhYywgZnJhYyk7Cj4gKwo+
ICsJCWlmIChNRVNPTl9QQVJNX0FQUExJQ0FCTEUoJnBsbC0+ZnJhY19tb2RlKSkKPiArCQkJbWVz
b25fcGFybV93cml0ZShjbGstPm1hcCwgJnBsbC0+ZnJhY19tb2RlLCAhIWZyYWMpOwo+ICAJfQo+
ICAKPiAgCS8qIElmIHRoZSBwbGwgaXMgc3RvcHBlZCwgYmFpbCBvdXQgbm93ICovCgpbU2V2ZXJp
dHk6IE1lZGl1bV0KU2hvdWxkIG1lc29uX2Nsa19wbGxfcmVjYWxjX3JhdGUoKSBhbHNvIGNoZWNr
IHBsbC0+ZnJhY19tb2RlPwoKUmlnaHQgbm93IG1lc29uX2Nsa19wbGxfcmVjYWxjX3JhdGUoKSBh
bHdheXMgcmVhZHMgcGxsLT5mcmFjIHdoZW4gaXQgaXMKY29uZmlndXJlZC4gIElmIHRoZSBib290
bG9hZGVyIG9yIHJlc2V0IHN0YXRlIGxlYXZlcyBwbGwtPmZyYWNfbW9kZQpjbGVhcmVkIHdpdGgg
bm9uLXplcm8gYml0cyBpbiBwbGwtPmZyYWMsIG1lc29uX2Nsa19wbGxfcmVjYWxjX3JhdGUoKQpy
ZXBvcnRzIGEgZnJhY3Rpb25hbCByYXRlIHdoaWxlIHRoZSBoYXJkd2FyZSBydW5zIGluIGludGVn
ZXIgbW9kZS4KCldoZW4gYSBjYWxsZXIgbGF0ZXIgcmVxdWVzdHMgdGhhdCBmcmFjdGlvbmFsIHJh
dGUsCmNsa19jb3JlX3NldF9yYXRlX25vbG9jaygpIHNlZXMgbm8gY2hhbmdlIGFuZCBza2lwcwpt
ZXNvbl9jbGtfcGxsX3NldF9yYXRlKCksIGxlYXZpbmcgcGxsLT5mcmFjX21vZGUgZGlzYWJsZWQu
ICBUcmVhdGluZwpmcmFjIGFzIDAgd2hlbiBwbGwtPmZyYWNfbW9kZSBpcyBhcHBsaWNhYmxlIGFu
ZCByZWFkcyAwIGF2b2lkcyB0aGlzLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8v
c2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxMi1hbWxfcGxsX2Nsb2NrLXYyLTAtZTIzYjYw
ZThhM2Q4QGFsaWVsLmZyP3BhcnQ9MgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0Bs
aXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlz
dGluZm8vbGludXgtYW1sb2dpYwo=
