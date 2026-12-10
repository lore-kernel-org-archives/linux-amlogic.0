Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66454606A688
	for <linux-amlogic@archiver.kernel.org>; Thu, 10 Dec 2026 11:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ci/6wG0T;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NxtZTUfp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JXFBtmyp1687Ut6hL9IARiSPL9+A3z+Zh5BgiV7pHl4=; b=ci/6wG0T3h9zS7xSMqPcIKzUF7
	rdz0W11nSfFJLFS10PMMMci4bskz1VZD5sY6ARSF5j2hiu8xECO3r6vWA6viqedzoRSHl+kjlVb0X
	rqrcORc5mOdAulSFpKtM+hGNQwU6HS1ei1WYIdx6UyR/kDc++Rmnc/dKQYuOEEz9izdS3ddBAPNbU
	01m2aUuNcdBSFX/sohFPiZhRFilWaIFJfzJtBLCXKQoWLWaxQmoZS1J1dl/UUZCPEm2y1qdY8q5JW
	7H5NQEm+yRHCy7sd9dbgd4JJsdbPa2oltsHXVLSSRGIr+DHW0xN364qhr7yVsVeTjZ+AWdu5dxQKR
	ZTAB4pog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcbu-0000000EpsP-3qN0;
	Thu, 10 Dec 2026 11:46:54 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcbt-0000000EpsH-3wtA
	for linux-amlogic@lists.infradead.org;
	Thu, 10 Dec 2026 11:46:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AC19944434;
	Thu, 10 Dec 2026 11:46:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C3C51F00936;
	Thu, 10 Dec 2026 11:46:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903213;
	bh=pci9hUPaqwmgzE53GJXrhrXHs8a/qO4tymWf4G/tAyg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NxtZTUfpJUxRGYpU9O2qtU/SSD8BMoRyMauYh1Gn44gyaw8SDXhTG5TFLs+Ao5ApG
	 1xiXN4LudEJqzExptWmtNahYS+AAyinAf9+JEwE7ur2nEvKRpLtOhGGavHfY32awDO
	 QIWngTPPc+2g0ndxzYrmnW+jBT1d6MzUhsyH3o/0guMpfll9xCDJbCv955Te2AlDpV
	 mwue939SAut8ah3UgFfPSE6lwHcbcjS0hS01YAV/MiLfJGNKpJccxBO6xDQbtF/e2I
	 TDMiLaFwdRfF4fMCumCJEWnOlpUNQTjnMpk77XrYXN0wrf5e9yXDkwBdxwwaHcEuC9
	 CroMLBPgS7TbA==
Message-ID: <sashiko-outbox-260942@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 08/14] clk: meson: gxbb: Model the PLL
 pre-divider as a divider clock
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261210-meson_refactor_n-v4-8-c9c808b4a7ad@amlogic.com>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-8-c9c808b4a7ad@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 11:46:52 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGNsazogbWVzb246IGd4
YmI6IEhETUkgcHJlLWRpdmlkZXJzIHVzZSBBTExPV19aRVJPIGluc3RlYWQgb2YKICBJTlZBTElE
X1pFUk8KLSBbTG93XSBjbGs6IG1lc29uOiBneGJiOiByZWR1bmRhbnQgZHVwbGljYXRlIGd4bF9n
cDBfcHJlZGl2IGNsb2NrCiAgZGVmaW5pdGlvbgotLQoKY29tbWl0IDJmMTFkZGNkN2IyNjY0MTgy
NmU5ZTNmZmNkNTRmYjUzZTk5MGRhYzQKQXV0aG9yOiBKaWFuIEh1IDxqaWFuLmh1QGFtbG9naWMu
Y29tPgoKY2xrOiBtZXNvbjogZ3hiYjogTW9kZWwgdGhlIFBMTCBwcmUtZGl2aWRlciBhcyBhIGRp
dmlkZXIgY2xvY2sKClRoaXMgY29tbWl0IHNwbGl0cyB0aGUgUExMIHByZS1kaXZpZGVycyBvdXQg
b2YgdGhlIEdYQkIgYW5kIEdYTCBQTEwgRENPCmRlZmluaXRpb25zIGludG8gc2VwYXJhdGUgcmVn
bWFwIGRpdmlkZXIgY2xvY2tzIGFuZCBjb252ZXJ0cyB0aGUgR1AwIFBMTApwYXJhbWV0ZXIgdGFi
bGVzIHRvIHBsbF9tdWx0X3JhbmdlIGRlc2NyaXB0aW9ucy4KCj4gZGlmZiAtLWdpdCBhL2RyaXZl
cnMvY2xrL21lc29uL2d4YmIuYyBiL2RyaXZlcnMvY2xrL21lc29uL2d4YmIuYwo+IGluZGV4IDJk
NTEyOGMwYmY5ZTYuLjY5YmEwNmMzNjdmMjQgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9jbGsvbWVz
b24vZ3hiYi5jCj4gKysrIGIvZHJpdmVycy9jbGsvbWVzb24vZ3hiYi5jCgpbIC4uLiBdCgo+IEBA
IC0xOTIsNiArMjEwLDI5IEBAIHN0YXRpYyBzdHJ1Y3QgY2xrX2ZpeGVkX2ZhY3RvciBneGJiX2hk
bWlfcGxsX3ByZV9tdWx0ID0gewo+ICAJfSwKPiAgfTsKPiAgCj4gK3N0YXRpYyBzdHJ1Y3QgY2xr
X3JlZ21hcCBneGJiX2hkbWlfcHJlZGl2ID0gewo+ICsJLmRhdGEgPSAmKHN0cnVjdCBjbGtfcmVn
bWFwX2Rpdl9kYXRhKXsKPiArCQkub2Zmc2V0ID0gSEhJX0hETUlfUExMX0NOVEwsCj4gKwkJLnNo
aWZ0CT0gOSwKPiArCQkud2lkdGgJPSA1LAo+ICsJCS8qIFRoZSBwcmUtZGl2aWRlcjogZGl2aWRl
IGJ5IDEsIDQ4IE1IeiBpbnB1dCAqLwo+ICsJCS5mbGFncwk9IENMS19ESVZJREVSX09ORV9CQVNF
RCB8IENMS19ESVZJREVSX0FMTE9XX1pFUk8sCj4gKwl9LAoKWyAuLi4gXQoKPiArc3RhdGljIHN0
cnVjdCBjbGtfcmVnbWFwIGd4bF9oZG1pX3ByZWRpdiA9IHsKPiArCS5kYXRhID0gJihzdHJ1Y3Qg
Y2xrX3JlZ21hcF9kaXZfZGF0YSl7Cj4gKwkJLm9mZnNldCA9IEhISV9IRE1JX1BMTF9DTlRMLAo+
ICsJCS5zaGlmdAk9IDksCj4gKwkJLndpZHRoCT0gNSwKPiArCQkvKgo+ICsJCSAqIFRoZSBwcmUt
ZGl2aWRlcjogZGl2aWRlIGJ5IDEsIDI0IE1IeiBpbnB1dC4KPiArCQkgKiBUaGUgc2FtZSBhcHBs
aWVzIHRvIGJlbG93Lgo+ICsJCSAqLwo+ICsJCS5mbGFncwk9IENMS19ESVZJREVSX09ORV9CQVNF
RCB8IENMS19ESVZJREVSX0FMTE9XX1pFUk8sCj4gKwl9LAoKW1NldmVyaXR5OiBNZWRpdW1dClNo
b3VsZCBneGJiX2hkbWlfcHJlZGl2IGFuZCBneGxfaGRtaV9wcmVkaXYgdXNlIENMS19ESVZJREVS
X0lOVkFMSURfWkVSTwppbnN0ZWFkIG9mIENMS19ESVZJREVSX0FMTE9XX1pFUk8/CgpXaXRoIENM
S19ESVZJREVSX0FMTE9XX1pFUk8sIF9nZXRfZGl2KCkgdHVybnMgYW4gdW5pbml0aWFsaXplZCB6
ZXJvCnByZS1kaXZpZGVyIGludG8gYSBkaXZpZGUtYnktMSBieXBhc3MuICBXaGVuIEhISV9IRE1J
X1BMTF9DTlRMWzEzOjldIHJlYWRzCnplcm8gb3V0IG9mIHJlc2V0IGJlZm9yZSB0aGUgRFJNIGRy
aXZlciBwcm9ncmFtcyB0aGUgSERNSSBQTEwsCmRpdmlkZXJfcmVjYWxjX3JhdGUoKSByZXBvcnRz
IDQ4IE1IeiBvbiBHWEJCIG9yIDI0IE1IeiBvbiBHWEwgaW5zdGVhZCBvZgowIEh6LCBhbmQgZGl2
aWRlcl9yb19kZXRlcm1pbmVfcmF0ZSgpIHN1Y2NlZWRzIGluc3RlYWQgb2YgcmV0dXJuaW5nIC1F
SU5WQUwuCgpCZWZvcmUgdGhpcyBjaGFuZ2UsIG1lc29uX2Nsa19wbGxfcmVjYWxjX3JhdGUoKSBy
ZXR1cm5lZCAwIHdoZW4gbiA9PSAwLAphbmQgbWVzb25faGRtaV9wbGxfc2V0X3BhcmFtcygpIGFs
d2F5cyBwcm9ncmFtcyBOID0gMSAoMHgyMDApIHJhdGhlciB0aGFuCjAuICBFYXJsaWVyIGNvbW1p
dCAiY2xrOiBkaXZpZGVyOiBBZGQgQ0xLX0RJVklERVJfSU5WQUxJRF9aRVJPIGZsYWciIGluCnRo
aXMgc2VyaWVzIGFkZGVkIENMS19ESVZJREVSX0lOVkFMSURfWkVSTyBmb3IgdGhpcyByZXNldCBz
dGF0ZS4KClsgLi4uIF0KCj4gK3N0YXRpYyBzdHJ1Y3QgY2xrX3JlZ21hcCBneGJiX2dwMF9wcmVk
aXYgPSB7Cj4gKwkuZGF0YSA9ICYoc3RydWN0IGNsa19yZWdtYXBfZGl2X2RhdGEpewo+ICsJCS5v
ZmZzZXQgPSBISElfR1AwX1BMTF9DTlRMLAo+ICsJCS5zaGlmdAk9IDksCj4gKwkJLndpZHRoCT0g
NSwKPiArCQkudGFibGUJPSBneGJiX2dwMF9wbGxfcHJlZGl2X2Rpdl90YWJsZSwKPiArCQkuZmxh
Z3MgPSBDTEtfRElWSURFUl9JTlZBTElEX1pFUk8sCj4gKwl9LAo+ICsJLmh3LmluaXQgPSAmKHN0
cnVjdCBjbGtfaW5pdF9kYXRhKXsKPiArCQkubmFtZSA9ICJncDBfcHJlZGl2IiwKPiArCQkub3Bz
ID0gJmNsa19yZWdtYXBfZGl2aWRlcl9vcHMsCj4gKwkJLnBhcmVudF9kYXRhID0gJihjb25zdCBz
dHJ1Y3QgY2xrX3BhcmVudF9kYXRhKSB7Cj4gKwkJCS5md19uYW1lID0gInh0YWwiLAo+ICsJCX0s
Cj4gKwkJLm51bV9wYXJlbnRzID0gMSwKPiArCX0sCj4gK307CgpbIC4uLiBdCgo+ICtzdGF0aWMg
c3RydWN0IGNsa19yZWdtYXAgZ3hsX2dwMF9wcmVkaXYgPSB7Cj4gKwkuZGF0YSA9ICYoc3RydWN0
IGNsa19yZWdtYXBfZGl2X2RhdGEpewo+ICsJCS5vZmZzZXQgPSBISElfR1AwX1BMTF9DTlRMLAo+
ICsJCS5zaGlmdAk9IDksCj4gKwkJLndpZHRoCT0gNSwKPiArCQkudGFibGUJPSBneGJiX2dwMF9w
bGxfcHJlZGl2X2Rpdl90YWJsZSwKPiArCQkuZmxhZ3MJPSBDTEtfRElWSURFUl9JTlZBTElEX1pF
Uk8sCj4gKwl9LAo+ICsJLmh3LmluaXQgPSAmKHN0cnVjdCBjbGtfaW5pdF9kYXRhKXsKPiArCQku
bmFtZSA9ICJncDBfcHJlZGl2IiwKPiArCQkub3BzID0gJmNsa19yZWdtYXBfZGl2aWRlcl9vcHMs
Cj4gIAkJLnBhcmVudF9kYXRhID0gJihjb25zdCBzdHJ1Y3QgY2xrX3BhcmVudF9kYXRhKSB7Cj4g
IAkJCS5md19uYW1lID0gInh0YWwiLAo+ICAJCX0sCj4gIAkJLm51bV9wYXJlbnRzID0gMSwKPiAg
CX0sCj4gIH07CgpbU2V2ZXJpdHk6IExvd10KSXMgZ3hsX2dwMF9wcmVkaXYgbmVlZGVkIGhlcmU/
ICBJdCBpcyBpZGVudGljYWwgdG8gZ3hiYl9ncDBfcHJlZGl2LCBzbwpneGxfZ3AwX3BsbF9kY28g
YW5kIGd4bF9od19jbGtzW0NMS0lEX0dQMF9QUkVESVZdIGNhbiBzaGFyZQomZ3hiYl9ncDBfcHJl
ZGl2Lmh3IGRpcmVjdGx5LCBsaWtlIGd4YmJfZml4ZWRfcHJlZGl2IGFuZCBneGJiX3N5c19wcmVk
aXYuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNo
c2V0LzIwMjYxMjEwLW1lc29uX3JlZmFjdG9yX24tdjQtMC1jOWM4MDhiNGE3YWRAYW1sb2dpYy5j
b20/cGFydD04CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVh
ZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1h
bWxvZ2ljCg==
