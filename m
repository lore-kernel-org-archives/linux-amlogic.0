Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A9A4606A332
	for <linux-amlogic@archiver.kernel.org>; Sun, 20 Dec 2026 13:28:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dXLq4smM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aGEnZX6o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3eFnkm6mPSL/2mxUlVKOhKvIC7jfgIlfqM8o9euVRYM=; b=dXLq4smMlHDCzwSVDrDuP36D9k
	QThermNhjeP2Z7mnalfm3OfIO2/Tr2geQibabm9iWl2jmp7dP5uP1W4IpG2ipZWO6L1eiEyuIE2rM
	JapRR0T5svCqY6/4onpFOUFORnVyBSLS0cU5aYXMjCAmU4sDgSD+rXvCygcka3CJkj6hLKKhXTeU5
	Hpar7CVS6LAsC0p1TpNbNXwRzBENbAVKayPMEo9NAMOu2xLkdtUS7gZWF+kYLrK32D18RWBnS1nH8
	Q5cN3nMKdkJhlwkfpGqt/tsH/gmrV1e8nKN/SN24u53HaHiNn5YBz6i0KlQrxFTSYNSbSrk5Aot0I
	WKAMz6Fw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGxM-00000006FKx-0UX3;
	Sun, 20 Dec 2026 13:28:08 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGxK-00000006FKq-0lwa
	for linux-amlogic@lists.infradead.org;
	Sun, 20 Dec 2026 13:28:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 521856128D;
	Sun, 20 Dec 2026 13:28:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAE361F000D9;
	Sun, 20 Dec 2026 13:28:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797773285;
	bh=WJNojvSi+6m0RbhzxiiG6xy6D9NrvcVKNN4vF+TmOfU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aGEnZX6oh7nDkRNAyrQ8divVWo2R4mevHkGQ50VeV4mCrmD4kx3TJx+N3YbjUrhis
	 7WNstusj+vZEfBEfYpzLH8CKjHsf4wTLa0knECrfvGQ0IE5b6Agd/cjCDQ79eTmnA8
	 wKXwJ1VGxtart4F8Vc27X3AlCbn7fcvvnTorMwh7SlJ3Fg42ow8oPt/TZ3qf1CO2Da
	 LrK0R1kOMeMmhMfbPPTrQ6VSYGknLhfTxDNoEd3utElSsgD8rBh1oJEJB5Z4lg5u5y
	 HUYwps6IRUZ+IeoQBHrA7jbIjuJY5jWnr8RrXlc21laBIIu7sXyY4NfX1jA08G3zdG
	 VX3e7o728MTDA==
Message-ID: <sashiko-outbox-280370@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] pinctrl: meson: Add Amlogic SC2 pin controller
To: "Mayank Raut" <msingh2127@gmail.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261220-sc2-pinctrl-v1-2-f736299d0cbe@gmail.com>
References: <20261220-sc2-pinctrl-v1-0-f736299d0cbe@gmail.com>
 <20261220-sc2-pinctrl-v1-2-f736299d0cbe@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 13:28:04 +0000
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIHBpbmN0cmw6IG1lc29u
OiB3cm9uZyBiYW5rIEEgZHJpdmUtc3RyZW5ndGggYml0IG9mZnNldCBpbiBTQzIKLSBbTWVkaXVt
XSBwaW5jdHJsOiBtZXNvbjogU1BEWCBhbmQgTU9EVUxFX0xJQ0VOU0UgbWlzbWF0Y2ggaW4gU0My
CiAgZHJpdmVyCi0tCgpjb21taXQgZjlhM2NjODg4ZTkxMTg1Mzk2Y2M2YzQ5YTkzY2E2YzZiZWIy
NWRjYgpBdXRob3I6IE1heWFuayBSYXV0IDxtc2luZ2gyMTI3QGdtYWlsLmNvbT4KCnBpbmN0cmw6
IG1lc29uOiBBZGQgQW1sb2dpYyBTQzIgcGluIGNvbnRyb2xsZXIKClRoaXMgY29tbWl0IGFkZHMg
dGhlIHBlcmlwaGVyYWxzIHBpbiBjb250cm9sbGVyIGRyaXZlciBmb3IgdGhlIEFtbG9naWMKU0My
IChTOTA1WDQpIFNvQyB1c2luZyB0aGUgQVhHLXN0eWxlIHBpbm11eCBmcmFtZXdvcmsuCgpMaW5r
OiBodHRwczovL25lc3Qtb3Blbi1zb3VyY2UuZ29vZ2xlc291cmNlLmNvbS9tYW5pZmVzdF9yZXBv
cy9rZXJuZWwvKy8zODI2OTQ0YTkxNjBiNmU5YjhjYzg4M2Q5Njk2YmM1MTZmNGNmMDE5L2RyaXZl
cnMvcGluY3RybC9tZXNvbi9waW5jdHJsLW1lc29uLXNjMi5jCgo+IGRpZmYgLS1naXQgYS9kcml2
ZXJzL3BpbmN0cmwvbWVzb24vcGluY3RybC1tZXNvbi1zYzIuYyBiL2RyaXZlcnMvcGluY3RybC9t
ZXNvbi9waW5jdHJsLW1lc29uLXNjMi5jCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQKPiBpbmRleCAw
MDAwMDAwMDAwMDAwLi4wMjcwY2M5NmY3MjlhCj4gLS0tIC9kZXYvbnVsbAo+ICsrKyBiL2RyaXZl
cnMvcGluY3RybC9tZXNvbi9waW5jdHJsLW1lc29uLXNjMi5jCj4gQEAgLTAsMCArMSwxMzY0IEBA
Cj4gKy8vIFNQRFgtTGljZW5zZS1JZGVudGlmaWVyOiAoR1BMLTIuMCsgT1IgTUlUKQo+ICsvKgo+
ICsgKiBQaW4gY29udHJvbGxlciBhbmQgR1BJTyBkcml2ZXIgZm9yIEFtbG9naWMgU0MyIFNvQy4K
PiArICoKPiArICogUGluLCBncm91cCwgZnVuY3Rpb24gYW5kIGJhbmsgZGF0YSBkZXJpdmVkIGZy
b20gdGhlIEFtbG9naWMgdmVuZG9yIGtlcm5lbAo+ICsgKiAoTGludXggNS40LCBHUEwtMi4wKS4K
PiArICoKPiArICogQ29weXJpZ2h0IChjKSAyMDE5IEFtbG9naWMsIEluYy4gQWxsIHJpZ2h0cyBy
ZXNlcnZlZC4KPiArICovCgpbU2V2ZXJpdHk6IE1lZGl1bV0KRG8gdGhlIFNQRFgtTGljZW5zZS1J
ZGVudGlmaWVyIGFuZCBNT0RVTEVfTElDRU5TRSgiRHVhbCBCU0QvR1BMIikgbWF0Y2gKdGhlIHN0
YXRlZCBHUEwtMi4wIHByb3ZlbmFuY2U/CgpUaGUgaGVhZGVyIGNvbW1lbnQgYW5kIGNvbW1pdCBt
ZXNzYWdlIHN0YXRlIHRoYXQgdGhlIHRhYmxlcyBjb21lIGZyb20KQW1sb2dpYydzIExpbnV4IDUu
NCBHUEwtMi4wIHZlbmRvciBrZXJuZWwsIHdoaWNoIGNhbm5vdCBiZSByZWxpY2Vuc2VkIHRvCkdQ
TC0yLjArLCBNSVQsIG9yIEJTRCB3aXRob3V0IGEgZ3JhbnQgZnJvbSB0aGUgY29weXJpZ2h0IGhv
bGRlci4KCk1PRFVMRV9MSUNFTlNFKCJEdWFsIEJTRC9HUEwiKSBhdCB0aGUgZW5kIG9mIHRoZSBm
aWxlIGFsc28gY29udHJhZGljdHMgdGhlCk1JVCBvcHRpb24gaW4gdGhlIFNQRFggaGVhZGVyIHBl
ciBEb2N1bWVudGF0aW9uL3Byb2Nlc3MvbGljZW5zZS1ydWxlcy5yc3QuCgpTaG91bGQgdGhlc2Ug
YmUgY2hhbmdlZCB0byBHUEwtMi4wLW9ubHkgYW5kIE1PRFVMRV9MSUNFTlNFKCJHUEwiKSwgb3IK
YWxpZ25lZCBjb25zaXN0ZW50bHkgaWYgdGhlIHVwc3RyZWFtIEFtbG9naWMgc291cmNlIGlzIGR1
YWwtbGljZW5zZWQ/CgpbIC4uLiBdCgo+ICtzdGF0aWMgY29uc3Qgc3RydWN0IG1lc29uX2Jhbmsg
bWVzb25fc2MyX3BlcmlwaHNfYmFua3NbXSA9IHsKClsgLi4uIF0KCj4gKwlCQU5LX0RTKCJBIiwg
R1BJT0FfMTQsICAgR1BJT0FfMTUsICAgMCwgMSwKPiArCQkweDczLCAxNCwgIDB4NzQsICAxNCwg
MHg3MiwgMTQsIDB4NzEsIDE0LCAweDcwLCAxNCwgMHg3NywgMjgpLAoKW1NldmVyaXR5OiBNZWRp
dW1dClNob3VsZCB0aGUgZHJpdmUtc3RyZW5ndGggYml0IG9mZnNldCBmb3IgYmFuayBBIGJlIDE0
IGluc3RlYWQgb2YgMjg/CgptZXNvbl9jYWxjX3JlZ19hbmRfYml0KCkgbXVsdGlwbGllcyBkZXNj
LT5iaXQgYnkgdGhlIDItYml0IGRyaXZlLXN0cmVuZ3RoCnN0cmlkZSBhbmQgY2FycmllcyB0aGUg
b3ZlcmZsb3cgaW50byB0aGUgcmVnaXN0ZXIgb2Zmc2V0OgoKZHJpdmVycy9waW5jdHJsL21lc29u
L3BpbmN0cmwtbWVzb24uYzptZXNvbl9jYWxjX3JlZ19hbmRfYml0KCkgewoJLi4uCgkqYml0ID0g
KGRlc2MtPmJpdCArIHBpbiAtIGJhbmstPmZpcnN0KSAqIG1lc29uX2JpdF9zdHJpZGVzW3JlZ190
eXBlXTsKCSpyZWcgPSAoZGVzYy0+cmVnICsgKCpiaXQgLyAzMikpICogNDsKCSpiaXQgJj0gMHgx
ZjsKfQoKV2l0aCAyOCwgY29uZmlndXJpbmcgZHJpdmUgc3RyZW5ndGggb24gR1BJT0FfMTQgb3Ig
R1BJT0FfMTUgY29tcHV0ZXMgYml0Cm9mZnNldHMgNTYgYW5kIDU4LCBzbyBtZXNvbl9waW5jb25m
X3NldF9kcml2ZV9zdHJlbmd0aCgpIHdyaXRlcyBiaXRzCjI0Li4yNyBvZiByZWdpc3RlciAweDc4
IGluc3RlYWQgb2YgYml0cyAyOC4uMzEgb2YgcmVnaXN0ZXIgMHg3Ny4KCi0tIApTYXNoaWtvIEFJ
IHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMjAtc2MyLXBp
bmN0cmwtdjEtMC1mNzM2Mjk5ZDBjYmVAZ21haWwuY29tP3BhcnQ9MgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxp
c3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRl
YWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
