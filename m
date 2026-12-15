Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4032606A31D
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 22:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=POKcTrUM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y++NIyMI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xuXBQr17JgnvIXNEG9qR72PBe66HmGX8i+JePqdlvDI=; b=POKcTrUMBVoQByk10kZda9X0C/
	RZ/fR9bGECNtbN5xwmLAq/zhWeBbLV2Civ58zTfKjgdCWkHpDQh50KGtT9VoB+p+XHC519nc6nbt1
	AMkEN52gg1J4YIXRFeXU+ZufgRq9LL3mfW0IMTZplPnoNB5PnpgHvZKd+9YCbgQz/Zcnx05ItiotM
	LL8nD37a/CpszMvCWPQ9fZPUp1uDdRNxTW1lcIil5x4FzTb+4ynLgewmIvb5BIMF5vqPFbHrZKTEy
	f7UbR13WaEDzYTg6x2cRm+MGJxBMaxA8Cao4mLKWplTdggIPXZwKkw6M2XRRhmVV7HG2phJAbFwR3
	/31YA8Lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbSB-0000000BmWr-1LO2;
	Tue, 15 Dec 2026 22:57:03 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbS9-0000000BmUm-22XE
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 22:57:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D6A1E40094;
	Tue, 15 Dec 2026 22:57:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75AD81F00936;
	Tue, 15 Dec 2026 22:57:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375420;
	bh=CHtNHDNBDiA1mmgLuf2YS2K+Oxp+IVrWi6SnMndeRQM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y++NIyMIrWh9UotX7z0xP8PxdBZ05UtYDUq5MVol/+RtYgqCYDOAt3HlOjn7EjQWB
	 UxnxNHwPqX7uzUxN5pJO432YpqutT0UZnNbZ6DbluPMq4zhNmBcowNXrGoD1yhU7ul
	 u0UZ5QrmSVizgpeDkOyMndpns+6kOF7dARbAFHj8gr4OVE998YHctXzqyH+MPYleOm
	 aLRNv/+ISdKhQT6gHcVUoUu89N9cRbz38sQAexgJAvFMRvlh2HQ8vWANhMrnniB1ch
	 rQP/XIcxfKjPHMiuFHKvmWikeZyAmi7zzvM6WYjiQauzEm1eXdrRG3OlOkKKGg1P9p
	 zvdJZ+1zaPaKA==
Message-ID: <sashiko-outbox-271555@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] mmc: meson-gx: support HS400 on the T7
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261215224031.292008-3-tanure@linux.com>
References: <20261215224031.292008-1-tanure@linux.com>
 <20261215224031.292008-3-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 22:56:58 +0000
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIG1tYzogbWVzb24tZ3g6
IG1lc29uX21tY19zZXRfaHM0MDAoKSBtb2RpZmllcyBTRF9FTU1DX0NMT0NLCiAgd2hpbGUgdW5n
YXRlZAotIFtMb3ddIG1tYzogbWVzb24tZ3g6IHVubG9ja2VkIFNEX0VNTUNfSVJRX0VOIFJNVyBh
bmQgSVJRX0VOX0NNRF9TRVRVUAogIGNsb2JiZXIKLS0KCmNvbW1pdCBjYWVmYjhmYTgxNmEyNWVj
NDA2ZmE2NzJkMTM1NDg4NzU0NjIzMWNjCkF1dGhvcjogTHVjYXMgVGFudXJlIDx0YW51cmVAbGlu
dXguY29tPgoKbW1jOiBtZXNvbi1neDogc3VwcG9ydCBIUzQwMCBvbiB0aGUgVDcKClRoaXMgY29t
bWl0IGVuYWJsZXMgZU1NQyBIUzQwMCBtb2RlIG9uIHRoZSBBbWxvZ2ljIFQ3IGJ5IGNvbmZpZ3Vy
aW5nIHRoZQpkYXRhIHN0cm9iZSwgY2xvY2sgcGhhc2UsIGFuZCBUWCBkZWxheSByZWdpc3RlcnMg
YW5kIGFkZGluZyBIUzQwMCBkYXRhCnN0cm9iZSBzaGlmdCB0dW5pbmcuCgo+IGRpZmYgLS1naXQg
YS9kcml2ZXJzL21tYy9ob3N0L21lc29uLWd4LW1tYy5jIGIvZHJpdmVycy9tbWMvaG9zdC9tZXNv
bi1neC1tbWMuYwo+IGluZGV4IGQyYjliNWRmOTU5NmMuLjljNWFjZTg0NzU4NjIgMTAwNjQ0Cj4g
LS0tIGEvZHJpdmVycy9tbWMvaG9zdC9tZXNvbi1neC1tbWMuYwo+ICsrKyBiL2RyaXZlcnMvbW1j
L2hvc3QvbWVzb24tZ3gtbW1jLmMKClsgLi4uIF0KCj4gQEAgLTU3NSw2ICs1ODMsODkgQEAgc3Rh
dGljIGludCBtZXNvbl9tbWNfcmVzYW1wbGluZ190dW5pbmcoc3RydWN0IG1tY19ob3N0ICptbWMs
IHUzMiBvcGNvZGUpCj4gIAlyZXR1cm4gLUVJTzsKPiAgfQo+ICAKPiArc3RhdGljIHZvaWQgbWVz
b25fbW1jX3NldF9oczQwMChzdHJ1Y3QgbWVzb25faG9zdCAqaG9zdCwgYm9vbCBlbmFibGUpCj4g
K3sKPiArCXUzMiB2YWw7CgpbIC4uLiBdCgo+ICsJdmFsID0gcmVhZGwoaG9zdC0+cmVncyArIFNE
X0VNTUNfSVJRX0VOKTsKPiArCWlmIChlbmFibGUpCj4gKwkJdmFsIHw9IElSUV9FTl9DTURfU0VU
VVA7Cj4gKwllbHNlCj4gKwkJdmFsICY9IH5JUlFfRU5fQ01EX1NFVFVQOwo+ICsJd3JpdGVsKHZh
bCwgaG9zdC0+cmVncyArIFNEX0VNTUNfSVJRX0VOKTsKCltTZXZlcml0eTogTG93XQpDYW4gdGhp
cyB1bmxvY2tlZCByZWFkLW1vZGlmeS13cml0ZSBvZiBTRF9FTU1DX0lSUV9FTiByYWNlIHdpdGgK
bWVzb25fbW1jX2lycSgpIGFuZCBsb3NlIHVwZGF0ZXMgdG8gSVJRX1NESU8gb3IgSVJRX0VOX0NN
RF9TRVRVUD8KCkFsbCBvdGhlciBydW50aW1lIHVwZGF0ZXMgdG8gU0RfRU1NQ19JUlFfRU4gZ28g
dGhyb3VnaApfX21lc29uX21tY19lbmFibGVfc2Rpb19pcnEoKSB1bmRlciBob3N0LT5sb2NrLCBp
bmNsdWRpbmcgZnJvbSBoYXJkaXJxCmNvbnRleHQgaW4gbWVzb25fbW1jX2lycSgpIHdoZW5ldmVy
IE1NQ19DQVBfU0RJT19JUlEgaXMgc2V0OgoKbWVzb25fbW1jX3NldF9oczQwMCgpCiAgdmFsID0g
cmVhZGwoU0RfRU1NQ19JUlFfRU4pCiAgPGhhcmRpcnE+CiAgICBtZXNvbl9tbWNfaXJxKCkKICAg
ICAgc3Bpbl9sb2NrKCZob3N0LT5sb2NrKQogICAgICBfX21lc29uX21tY19lbmFibGVfc2Rpb19p
cnEoLi4uLCAwKQogICAgICAgIHdyaXRlbChJUlFfRU5fTUFTSywgU0RfRU1NQ19JUlFfRU4pICA8
LS0gY2xlYXJzIElSUV9FTl9DTURfU0VUVVAKICAgICAgc3Bpbl91bmxvY2soJmhvc3QtPmxvY2sp
CiAgd3JpdGVsKHZhbCB8IElSUV9FTl9DTURfU0VUVVAsIFNEX0VNTUNfSVJRX0VOKSAgPC0tIGNs
b2JiZXJzIElSUV9TRElPCgpFdmVuIHdpdGhvdXQgdGhlIHJhY2UsIF9fbWVzb25fbW1jX2VuYWJs
ZV9zZGlvX2lycSgpIHdyaXRlcyBJUlFfRU5fTUFTSwpkaXJlY3RseSBpbnN0ZWFkIG9mIHByZXNl
cnZpbmcgb3RoZXIgYml0cywgc28gYSBUNyBob3N0IHdpdGggYm90aApjYXAtc2Rpby1pcnEgYW5k
IEhTNDAwIGVuYWJsZWQgbG9zZXMgSVJRX0VOX0NNRF9TRVRVUCB3aGVuIElSUV9TRElPCmZpcmVz
LgoKVGFraW5nIGhvc3QtPmxvY2sgd2l0aCBzcGluX2xvY2tfaXJxc2F2ZSgpIGhlcmUgYW5kIGhh
dmluZwpfX21lc29uX21tY19lbmFibGVfc2Rpb19pcnEoKSB1cGRhdGUgb25seSBJUlFfU0RJTyB3
b3VsZCBmaXggYm90aC4KClsgLi4uIF0KCj4gKwl2YWwgPSByZWFkbChob3N0LT5yZWdzICsgU0Rf
RU1NQ19DTE9DSyk7Cj4gKwl2YWwgJj0gfihDTEtfQ09SRV9QSEFTRV9NQVNLIHwgQ0xLX1RYX0RF
TEFZX01BU0soaG9zdCkpOwo+ICsJaWYgKGVuYWJsZSkgewo+ICsJCXZhbCB8PSBGSUVMRF9QUkVQ
KENMS19DT1JFX1BIQVNFX01BU0ssIENMS19QSEFTRV8wKTsKPiArCQl2YWwgfD0gQ0xLX0hTNDAw
X1RYX0RFTEFZIDw8IF9fZmZzKENMS19UWF9ERUxBWV9NQVNLKGhvc3QpKTsKPiArCX0gZWxzZSB7
Cj4gKwkJdmFsIHw9IEZJRUxEX1BSRVAoQ0xLX0NPUkVfUEhBU0VfTUFTSywgQ0xLX1BIQVNFXzE4
MCk7Cj4gKwl9Cj4gKwl3cml0ZWwodmFsLCBob3N0LT5yZWdzICsgU0RfRU1NQ19DTE9DSyk7Cgpb
U2V2ZXJpdHk6IE1lZGl1bV0KQ2FuIHdyaXRpbmcgQ0xLX0NPUkVfUEhBU0VfTUFTSyBhbmQgQ0xL
X1RYX0RFTEFZX01BU0sgaW4gU0RfRU1NQ19DTE9DSwpoZXJlIGdsaXRjaCB0aGUgYnVzIGNsb2Nr
PwoKbWVzb25fbW1jX3NldF9pb3MoKSBjYWxscyBtZXNvbl9tbWNfY2hlY2tfcmVzYW1wbGluZygp
IGJlZm9yZQptZXNvbl9tbWNfcHJlcGFyZV9pb3NfY2xvY2soKSwgc28gbWVzb25fbW1jX3NldF9o
czQwMCgpIGZsaXBzIHRoZSBjb3JlCmNsb2NrIHBoYXNlIGJ5IDE4MCBkZWdyZWVzIGFuZCBqdW1w
cyB0aGUgVFggZGVsYXkgYmV0d2VlbiAwIGFuZCAxNiB3aGlsZQp0aGUgY2xvY2sgaXMgc3RpbGwg
cnVubmluZy4KClRoZSBzYW1lIGhhcHBlbnMgaW4gcmV2ZXJzZSBkdXJpbmcgcmV0dW5pbmc6IG1t
Y19oczQwMF90b19oczIwMCgpIGxvd2Vycwp0aGUgY2xvY2sgdG8gNTIgTUh6IGJlZm9yZSBzd2l0
Y2hpbmcgdGltaW5nIHRvIE1NQ19USU1JTkdfTU1DX0REUjUyLCBhdAp3aGljaCBwb2ludCBob3N0
LT5kZHIgYW5kIGhvc3QtPnJlcV9yYXRlIGFyZSB1bmNoYW5nZWQgYW5kCm1lc29uX21tY19jbGtf
c2V0KCkgYmFpbHMgb3V0IHdpdGhvdXQgZ2F0aW5nIHRoZSBjbG9jayBhdCBhbGwuCgpTdWNoIGds
aXRjaGVzIG9uIGEgbGl2ZSBjbG9jayByaXNrIGNvbW1hbmQgb3IgQ1JDIGVycm9ycyBkdXJpbmcg
SFM0MDAKZW50cnkgYW5kIHJldHVuaW5nIGRvd25ncmFkZXMuICBVcGRhdGluZyB0aGUgSFM0MDAg
Y2xvY2sgc2V0dGluZ3MgaW5zaWRlCm1lc29uX21tY19jbGtfc2V0KCkgd2hpbGUgdGhlIGNsb2Nr
IGlzIGdhdGVkIGFuZCBDRkdfU1RPUF9DTE9DSyBpcyBzZXQsCmFuZCBjaGVja2luZyBob3N0LT5o
czQwMCBpbiBpdHMgZWFybHktcmV0dXJuIGNvbmRpdGlvbiwgd291bGQgYXZvaWQgdGhpcy4KCi0t
IApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAy
NjEyMTUyMjQwMzEuMjkyMDA4LTEtdGFudXJlQGxpbnV4LmNvbT9wYXJ0PTIKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGlu
ZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
