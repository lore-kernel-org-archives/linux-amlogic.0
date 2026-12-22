Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70CD1606A31A
	for <linux-amlogic@archiver.kernel.org>; Tue, 22 Dec 2026 09:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E4OegwBX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uaw5fmmr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aPt60GOlMQcErNz8bPYutNxUx+va6aaVxsoZvExh3mU=; b=E4OegwBX7lNWjL31ZQybjm+Mrf
	f5d5kJPdocQlMVtPbt1QVXbIlFa5c9a+Ase8+pJluBzlkGYkkwBVd4rxnR/DWEXtad+0S7gmnC0JA
	XvJoXZPyCl6d6DOEkiRfiYB7p0I8dkXVIuHpcznKU2fkwIKGdTqilbv7+WLSIvod7FpUyB/iLJUQH
	QnFEjdAFVBLGSDMrG55FcYXkwAWUblruGK8eA0aBAw+7mYhRj07G/rMKjRBplB8Gbu5kbhgvqM9uu
	zmPvU0GzJDOYKkgCPRMrjmXSkn484eggzJ/2oisTfcT1VMKu8uT1ioLwGlR6QogY2Eecq6yL1OIiu
	Rq5s6OIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfw2q-0000000AFJA-2aSa;
	Tue, 22 Dec 2026 09:20:32 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfw2p-0000000AFIi-22eS
	for linux-amlogic@lists.infradead.org;
	Tue, 22 Dec 2026 09:20:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EAE7A60DEA;
	Tue, 22 Dec 2026 09:20:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 564131F000D9;
	Tue, 22 Dec 2026 09:20:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797931230;
	bh=x50zcirjzXk/cbi6In5QJfA+f6eSymVIaOuW3k6nDQk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Uaw5fmmrpWkWsJdOX1fGRvFrstjJIIvelxFC7Mt8Gy3ZWYCgAN0pigT723FNp+fTl
	 LVDXQs37nkQsPVOxbNDf/fvj9mxWXXea0SmWa9T+FRWE3JYqpmT5Lpl0JGBuTKtAQ7
	 1xg7xozrIrAwo+LuyHgSW1CnUc+3iSBdvoSwuy0j7iR40QAXk9xhykcqrDgtDHmHus
	 YNNdVqQ8v+EgPKmXe+Vr6wdXsxpDI/qDqqh2syFk1Fz+tO3uNICLm0gCOPVIdnOcE/
	 +nOZ+QxgGOR4zksgwcH42i0XAZXSG2feadQSnXZrx2JjIkh/4YDFfeYCXk4p6jzSY/
	 JIFeytXw+C8kA==
Message-ID: <sashiko-outbox-284066@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] clk: meson: s4: Add SC2 peripheral controller
 data
To: "Mayank Raut" <msingh2127@gmail.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261222-sc2-clk-v2-4-028b71d9e1a6@gmail.com>
References: <20261222-sc2-clk-v2-0-028b71d9e1a6@gmail.com>
 <20261222-sc2-clk-v2-4-028b71d9e1a6@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 09:20:29 +0000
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gY2xrOiBtZXNvbjogYWJz
ZW50IFNDMiBjbG9jayBJRHMgcmV0dXJuIE5VTEwgZHVtbXkgY2xvY2sgaW4KICBtZXNvbl9jbGtf
aHdfZ2V0KCkKLS0KCmNvbW1pdCBiZjg2ZmE4YzU1ZjM2ZDVkYjJjZmNkM2M2YzZmMTQzMmQ1YTAy
ZjYwCkF1dGhvcjogTWF5YW5rIFJhdXQgPG1zaW5naDIxMjdAZ21haWwuY29tPgoKY2xrOiBtZXNv
bjogczQ6IEFkZCBTQzIgcGVyaXBoZXJhbCBjb250cm9sbGVyIGRhdGEKClRoaXMgY29tbWl0IHNw
bGl0cyB0aGUgUzQtb25seSBkZW1vZHVsYXRvciBhbmQgZXh0ZXJuYWwgQURDIGNsb2NrcyBpbnRv
CmEgc2VwYXJhdGUgdGFibGUgYW5kIGFkZHMgbWF0Y2ggZGF0YSBmb3IgdGhlIFNDMiBwZXJpcGhl
cmFscyBjbG9jawpjb250cm9sbGVyIHNoYXJpbmcgdGhlIHJlbWFpbmluZyBjbG9jayBkZWZpbml0
aW9ucy4KCkxpbms6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvZTZlYWM4NDctMDVjYi00NDg4
LWFmMjEtMGM5YzYyZTI5N2JmQGFtbG9naWMuY29tCkxpbms6IGh0dHBzOi8vbG9yZS5rZXJuZWwu
b3JnL3IvMjUyNDlmYTAtY2IwYy00MTAyLWJlMmMtOWUzN2YyMjVlZjFiQGFtbG9naWMuY29tCgo+
IGRpZmYgLS1naXQgYS9kcml2ZXJzL2Nsay9tZXNvbi9zNC1wZXJpcGhlcmFscy5jIGIvZHJpdmVy
cy9jbGsvbWVzb24vczQtcGVyaXBoZXJhbHMuYwo+IGluZGV4IDBkMjc1NjI4ZTc4ZjAuLjU3NDJi
OGZlYzE4YWUgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9jbGsvbWVzb24vczQtcGVyaXBoZXJhbHMu
Ywo+ICsrKyBiL2RyaXZlcnMvY2xrL21lc29uL3M0LXBlcmlwaGVyYWxzLmMKClsgLi4uIF0KCj4g
QEAgLTMyMzksNiArMzI0MiwxNCBAQCBzdGF0aWMgc3RydWN0IGNsa19odyAqczRfcGVyaXBoZXJh
bHNfaHdfY2xrc1tdID0gewo+ICB9Owo+ICAKPiAgc3RhdGljIGNvbnN0IHN0cnVjdCBtZXNvbl9j
bGtjX2RhdGEgczRfcGVyaXBoZXJhbHNfY2xrY19kYXRhID0gewo+ICsJLmh3X2Nsa3MgPSB7Cj4g
KwkJLmh3cyA9IHM0X3BlcmlwaGVyYWxzX2h3X2Nsa3MsCj4gKwkJLm51bSA9IEFSUkFZX1NJWkUo
czRfcGVyaXBoZXJhbHNfaHdfY2xrcyksCj4gKwkJLnNvY19od3MgPSBzNF9wZXJpcGhlcmFsc19z
b2NfY2xrcywKPiArCX0sCj4gK307Cj4gKwo+ICtzdGF0aWMgY29uc3Qgc3RydWN0IG1lc29uX2Ns
a2NfZGF0YSBzYzJfcGVyaXBoZXJhbHNfY2xrY19kYXRhID0gewo+ICAJLmh3X2Nsa3MgPSB7Cj4g
IAkJLmh3cyA9IHM0X3BlcmlwaGVyYWxzX2h3X2Nsa3MsCj4gIAkJLm51bSA9IEFSUkFZX1NJWkUo
czRfcGVyaXBoZXJhbHNfaHdfY2xrcyksCgpbU2V2ZXJpdHk6IE1lZGl1bV0KQ2FuIGxvb2tpbmcg
dXAgYW4gUzQtb25seSBjbG9jayBJRCBvbiBTQzIgc2lsZW50bHkgc3VjY2VlZCB3aXRoIGEgTlVM
TApkdW1teSBjbG9jaz8KCnNjMl9wZXJpcGhlcmFsc19jbGtjX2RhdGEgZXhwb3NlcyB0aGUgZnVs
bCBzNF9wZXJpcGhlcmFsc19od19jbGtzIHJhbmdlCndpdGggc29jX2h3cyBsZWZ0IE5VTEwsIGxl
YXZpbmcgQ0xLSURfREVNT0QgYW5kIHRoZSB0cmFpbGluZwpDTEtJRF9ERU1PRF9DT1JFX1NFTC4u
Q0xLSURfQURDX0VYVENMS19JTiBzbG90cyBhcyBpbi1ib3VuZHMgTlVMTAplbnRyaWVzLgoKV2hl
biBhIGNvbnN1bWVyIGNhbGxzIGNsa19nZXQoKSBmb3Igb25lIG9mIHRob3NlIElEcywgbWVzb25f
Y2xrX2h3X2dldCgpCnJldHVybnMgTlVMTCBkaXJlY3RseSBmcm9tIG1lc29uX2Nsa19od19hdCgp
LCB3aGljaCBjbGtfaHdfY3JlYXRlX2NsaygpCnByb3BhZ2F0ZXMgYXMgYSBub24tZXJyb3IgTlVM
TCBjbG9jay4gIEFzIGEgcmVzdWx0LCBjbGtfcHJlcGFyZV9lbmFibGUoKQphbmQgY2xrX3NldF9y
YXRlKCkgYmVjb21lIHNpbGVudCBuby1vcHMgYW5kIGNsa19nZXRfcmF0ZSgpIHJldHVybnMgMC4K
Cm1lc29uX2Nsa19od19nZXQoKSBzaG91bGQgcmV0dXJuIEVSUl9QVFIoLUVOT0VOVCkgd2hlbiBt
ZXNvbl9jbGtfaHdfYXQoKQpyZXR1cm5zIE5VTEwsIGFuZCBzYzJfcGVyaXBoZXJhbHNfY2xrY19k
YXRhLmh3X2Nsa3MubnVtIGRvZXMgbm90IG5lZWQgdG8KY292ZXIgdGhlIHRyYWlsaW5nIFM0LW9u
bHkgSURzIHBhc3QgQ0xLSURfQ0RBQy4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczov
L3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMjItc2MyLWNsay12Mi0wLTAyOGI3MWQ5ZTFh
NkBnbWFpbC5jb20/cGFydD00CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3Rz
LmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9saW51eC1hbWxvZ2ljCg==
