Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9F8606A335
	for <linux-amlogic@archiver.kernel.org>; Thu, 10 Dec 2026 11:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yS/mTS6Y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q49HEYxd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HxvOGYxYnsqawIs1y2TY41yXazmqxxBfr6HyN0Svps8=; b=yS/mTS6YVLETQtv3zGG9nzNa7I
	2uXhadE4I4oD1H6KBF3f4q+nkxShOSGKk6nDWC+APrcoNz/NTmyn0xRY16FLRqW3YRy6aOBrqnwbA
	Bm59PvZP8xr2qjHHGdNczsnUJJtELkYGt8r2k54GvFt5fw25A9q+Eiiy2LRuIQPY0DInHrseIx85B
	CBqIAYRyJAZuxmPzdOFsJ2K/hFy49OAzM99UmuvRF0UWqU87RugAsf9XlS6iJ4DrnEtntBe1ofUJD
	Y2SkI4S2lvNhxqwxRd61OK9WjH275BTZ/hkBYCeiNyg4/A7xSVRBi9YTXY3FSTxw4PFD++q+yGEtu
	80K5x/FA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcYc-0000000EpTd-2Cvl;
	Thu, 10 Dec 2026 11:43:30 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcYb-0000000EpTE-1I3K
	for linux-amlogic@lists.infradead.org;
	Thu, 10 Dec 2026 11:43:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F23E443BCA;
	Thu, 10 Dec 2026 11:43:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9244E1F00A07;
	Thu, 10 Dec 2026 11:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903008;
	bh=Tf/vyBf9XMhn/DK8lZIfqo7EPE83hr1OKj8XFi9/c0k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q49HEYxdMMmExEITwYy3O/RpEr/AnEbiyHl8Mq/CiUx6HZhdjE91R1CvpRoipZeab
	 Ac2gdKZrxJIylcvWidCF0Evbdv8PfyFAYyzL2hDN9sHGfhUoWpkomsVVixAyN5moCK
	 8Z0Ecp0y/ZYarJTGZCgWzBRsJ9UZzxK5fSR1bp31MF4MkbbQ1s6cDgaxXARJ3dR/0S
	 3NeFqZYEEhjAB/p0aO1g4yp6BJHfFLteDxgEagGQaMTlkHifJmP6WUottIBsf+oBJm
	 Hqk5g1KOfBObjZTNP8auPqfJMAAMAzZRrNKZ/TFuewYJmEypoIuzPS4zFQD/x052Rd
	 X6SxI5XXZ29zQ==
Message-ID: <sashiko-outbox-260934@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 06/14] clk: meson: a1: Model the PLL pre-divider
 as a divider clock
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261210-meson_refactor_n-v4-6-c9c808b4a7ad@amlogic.com>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-6-c9c808b4a7ad@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 11:43:28 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gY2xrOiBtZXNvbjogYTE6
IGExX2hpZmlfcGxsIHJlbGllcyBvbiB1bmltcGxlbWVudGVkIHBhcmVudAogIHJhdGUgbmVnb3Rp
YXRpb24KLS0KCmNvbW1pdCAzYmExZGNlZjBmMmE3Y2M5NjMyODY5OGFkZmVhY2U0NzRmYmRhZWE0
CkF1dGhvcjogSmlhbiBIdSA8amlhbi5odUBhbWxvZ2ljLmNvbT4KCmNsazogbWVzb246IGExOiBN
b2RlbCB0aGUgUExMIHByZS1kaXZpZGVyIGFzIGEgZGl2aWRlciBjbG9jawoKVGhpcyBjb21taXQg
bW9kZWxzIHRoZSBmaXhlZCBhbmQgaGlmaSBQTEwgcHJlLWRpdmlkZXJzIG9uIEFtbG9naWMgQTEg
YXMKc2VwYXJhdGUgY2xrX3JlZ21hcCBkaXZpZGVyIGNsb2NrcyBhbmQgcmVwYXJlbnRzIHRoZSBQ
TEwgY2xvY2tzIHRvIHRoZW0sCnJlbW92aW5nIHRoZSBkZWRpY2F0ZWQgbiBwYXJhbWV0ZXIgZnJv
bSBib3RoIFBMTCBkZWZpbml0aW9ucy4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvY2xrL21lc29u
L2ExLXBsbC5jIGIvZHJpdmVycy9jbGsvbWVzb24vYTEtcGxsLmMKPiBpbmRleCAxMDBjNDIyMTI1
NmU2Li5lNWUzM2NmNGFlZTA1IDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvY2xrL21lc29uL2ExLXBs
bC5jCj4gKysrIGIvZHJpdmVycy9jbGsvbWVzb24vYTEtcGxsLmMKClsgLi4uIF0KCj4gQEAgLTgz
LDYgKzk2LDMwIEBAIHN0YXRpYyBzdHJ1Y3QgY2xrX3JlZ21hcCBhMV9maXhlZF9wbGwgPSB7Cj4g
IAl9LAo+ICB9Owo+ICAKPiArLyogRm9yY2UgdGhlIHByZS1kaXZpZGVyIGF0IDEgdG8gbWluaW1p
emUgUExMIGppdHRlciAqLwo+ICtzdGF0aWMgY29uc3Qgc3RydWN0IGNsa19kaXZfdGFibGUgYTFf
aGlmaV9wbGxfcHJlZGl2X2Rpdl90YWJsZVtdID0gewo+ICsJeyAudmFsID0gMSwgLmRpdiA9IDEg
fSwKPiArCXsgLyogc2VudGluZWwgKi8gfQo+ICt9Owo+ICsKPiArc3RhdGljIHN0cnVjdCBjbGtf
cmVnbWFwIGExX2hpZmlfcHJlZGl2ID0gewo+ICsJLmRhdGEgPSAmKHN0cnVjdCBjbGtfcmVnbWFw
X2Rpdl9kYXRhKXsKPiArCQkub2Zmc2V0ID0gQU5BQ1RSTF9ISUZJUExMX0NUUkwwLAo+ICsJCS5z
aGlmdCA9IDEwLAo+ICsJCS53aWR0aCA9IDUsCj4gKwkJLnRhYmxlID0gYTFfaGlmaV9wbGxfcHJl
ZGl2X2Rpdl90YWJsZSwKPiArCQkuZmxhZ3MgPSBDTEtfRElWSURFUl9JTlZBTElEX1pFUk8sCj4g
Kwl9LAo+ICsJLmh3LmluaXQgPSAmKHN0cnVjdCBjbGtfaW5pdF9kYXRhKXsKPiArCQkubmFtZSA9
ICJoaWZpX3ByZWRpdiIsCj4gKwkJLm9wcyA9ICZjbGtfcmVnbWFwX2RpdmlkZXJfb3BzLAo+ICsJ
CS5wYXJlbnRfZGF0YSA9ICYoY29uc3Qgc3RydWN0IGNsa19wYXJlbnRfZGF0YSkgewo+ICsJCQku
ZndfbmFtZSA9ICJoaWZpcGxsX2luIiwKPiArCQl9LAo+ICsJCS5udW1fcGFyZW50cyA9IDEsCj4g
Kwl9LAo+ICt9Owo+ICsKPiAgc3RhdGljIGNvbnN0IHN0cnVjdCBwbGxfbXVsdF9yYW5nZSBhMV9o
aWZpX3BsbF9yYW5nZSA9IHsKPiAgCS5taW4gPSAzMiwKPiAgCS5tYXggPSA2NCwKPiBAQCAtMTA4
LDExICsxNDUsNiBAQCBzdGF0aWMgc3RydWN0IGNsa19yZWdtYXAgYTFfaGlmaV9wbGwgPSB7Cj4g
IAkJCS5zaGlmdCAgID0gMCwKPiAgCQkJLndpZHRoICAgPSA4LAo+ICAJCX0sCj4gLQkJLm4gPSB7
Cj4gLQkJCS5yZWdfb2ZmID0gQU5BQ1RSTF9ISUZJUExMX0NUUkwwLAo+IC0JCQkuc2hpZnQgICA9
IDEwLAo+IC0JCQkud2lkdGggICA9IDUsCj4gLQkJfSwKPiAgCQkuZnJhYyA9IHsKPiAgCQkJLnJl
Z19vZmYgPSBBTkFDVFJMX0hJRklQTExfQ1RSTDEsCj4gIAkJCS5zaGlmdCAgID0gMCwKPiBAQCAt
MTQwLDEwICsxNzIsMTEgQEAgc3RhdGljIHN0cnVjdCBjbGtfcmVnbWFwIGExX2hpZmlfcGxsID0g
ewo+ICAJLmh3LmluaXQgPSAmKHN0cnVjdCBjbGtfaW5pdF9kYXRhKXsKPiAgCQkubmFtZSA9ICJo
aWZpX3BsbCIsCj4gIAkJLm9wcyA9ICZtZXNvbl9jbGtfcGxsX29wcywKPiAtCQkucGFyZW50X2Rh
dGEgPSAmKGNvbnN0IHN0cnVjdCBjbGtfcGFyZW50X2RhdGEpIHsKPiAtCQkJLmZ3X25hbWUgPSAi
aGlmaXBsbF9pbiIsCj4gKwkJLnBhcmVudF9od3MgPSAoY29uc3Qgc3RydWN0IGNsa19odyAqW10p
IHsKPiArCQkJJmExX2hpZmlfcHJlZGl2Lmh3Cj4gIAkJfSwKPiAgCQkubnVtX3BhcmVudHMgPSAx
LAo+ICsJCS5mbGFncyA9IENMS19TRVRfUkFURV9QQVJFTlQsCj4gIAl9LAo+ICB9OwoKW1NldmVy
aXR5OiBNZWRpdW1dCkRvZXMgdGhpcyBicmVhayByYXRlIHNldHRpbmcgZm9yIGExX2hpZmlfcGxs
IHVudGlsIHBhcmVudC1yYXRlIG5lZ290aWF0aW9uCmlzIGFkZGVkIHRvIG1lc29uX2Nsa19wbGxf
ZGV0ZXJtaW5lX3JhdGUoKT8KCkR1cmluZyBwcm9iZSwgYTFfaGlmaV9wbGwgaXMgcmVnaXN0ZXJl
ZCBiZWZvcmUgYTFfaGlmaV9wcmVkaXYgYW5kCmExX2hpZmlfcGxsX2luaXRfcmVncyB3cml0ZXMg
MHgwMWYxODAwMCB0byBBTkFDVFJMX0hJRklQTExfQ1RSTDAsIGNsZWFyaW5nCnRoZSBwcmUtZGl2
aWRlciBhbmQgbSBmaWVsZHMgdG8gMC4gIFdpdGggQ0xLX0RJVklERVJfSU5WQUxJRF9aRVJPIGFu
ZCBhCnRhYmxlIG9ubHkgYWNjZXB0aW5nIHZhbCA9IDEsIGJvdGggYTFfaGlmaV9wcmVkaXYgYW5k
IGExX2hpZmlfcGxsIGNhY2hlIDAgSHouCgpBdCB0aGlzIGNvbW1pdCwgbWVzb25fY2xrX3BsbF9k
ZXRlcm1pbmVfcmF0ZSgpIGRvZXMgbm90IG5lZ290aWF0ZQpyZXEtPmJlc3RfcGFyZW50X3JhdGUs
IHNvIG1lc29uX2Nsa19nZXRfcGxsX3NldHRpbmdzKCkgZ2V0cyBhIDAgSHogcGFyZW50CnJhdGUg
YW5kIHJldHVybnMgLUVJTlZBTC4gIGNsa19jb3JlX3NldF9yYXRlX25vbG9jaygpIHRoZW4gcm91
bmRzIHRvIDAgSHosCm1hdGNoZXMgdGhlIGNhY2hlZCByYXRlLCBhbmQgcmV0dXJucyAwIHdpdGhv
dXQgcHJvZ3JhbW1pbmcgZWl0aGVyIGNsb2NrLgoKQSBzdWJzZXF1ZW50IGNsa19wcmVwYXJlX2Vu
YWJsZSgpIGVuYWJsZXMgdGhlIFBMTCB3aXRoIG4gPSAwIGFuZCBtID0gMCwKY2F1c2luZyBtZXNv
bl9jbGtfcGxsX3dhaXRfbG9jaygpIHRvIHNwaW4gZm9yIDEwMCBtcyB1bmRlciBlbmFibGVfbG9j
awpiZWZvcmUgZmFpbGluZyB3aXRoIC1FSU8uCgpMYXRlciBjb21taXQgImNsazogbWVzb246IHBs
bDogUmVtb3ZlIHRoZSBkZWRpY2F0ZWQgbiBwYXJhbWV0ZXIiIGFkZHMKcGFyZW50LXJhdGUgbmVn
b3RpYXRpb24gdG8gbWVzb25fY2xrX3BsbF9kZXRlcm1pbmVfcmF0ZSgpOyBpbnRyb2R1Y2luZyB0
aGF0CmNoYW5nZSBiZWZvcmUgY29udmVydGluZyB0aGUgU29DIFBMTCBkcml2ZXJzIHdvdWxkIHBy
ZXNlcnZlIGJpc2VjdGFiaWxpdHkuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9z
YXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjEwLW1lc29uX3JlZmFjdG9yX24tdjQtMC1jOWM4
MDhiNGE3YWRAYW1sb2dpYy5jb20/cGFydD02CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxv
Z2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
