Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECAEF606A31A
	for <linux-amlogic@archiver.kernel.org>; Thu, 10 Dec 2026 15:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i9667B9L;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gLLEqKtw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LZ2Yuy8l3zE7joPLQE3zNLiDzJIUdSJdGlAkCP+kNd4=; b=i9667B9Lu9n/CknQayyZSkBydL
	jqFlFxasGJe11BS+brPMqsHLsojf/T98r8p1ib3zp7wDffGrOaekiD4CXoL1QZnO/KS0+mP3gbmmZ
	f2q/YIAA1M7eOpzsTnZt04XQRsN0g8BKbQeG5R92utNyx97X141diGzMnlYIMoyXpqoBjCSMMnOa6
	d//YFA6HaVlX80aGiP2ngWFb9p81qeyqYlfeXgG5eH2SIP3kXLqwJv4GgOfDhCxB1vBdUme34oSen
	mpbOK6X04RMh8o3aYKGaFQJUCLlXY6cl323oIzYpkYeAqjBLAazMazaqTTH8AmEsWVYDGuFOZrLfc
	QyIRoJvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfvo-0000000Fhg7-1KBp;
	Thu, 10 Dec 2026 15:19:40 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfvn-0000000Fhft-0sMs
	for linux-amlogic@lists.infradead.org;
	Thu, 10 Dec 2026 15:19:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8B0534395C;
	Thu, 10 Dec 2026 15:19:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F5F21F0092B;
	Thu, 10 Dec 2026 15:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915977;
	bh=5A8YGWNYaphFfLd7Oj1O/8G6Y1pMbUEJbSuoQk2FkwM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gLLEqKtw798ByJ6cXFXOuSQiLdDarQzYi5xEl5i0KTTGTv61qlkrKiLGvOoI4zRFQ
	 P9v/Lz6RXUhxVQxsfnpQsHWu/uUZnBKyuoOi2kWyq+tlcR6c2mn127s9qDMsH6UMGS
	 9q+r/DU7Dtp/w46ek+4aNBN8slJPLVjprfuzXtMixlJ+l1rZXsMEpW+g6VPKdsR+yc
	 hoiCn1PEMhC7QEsIqARrYltP0oPg59V2yBWyJOeud6NoRRlGrmnhFYheNezZXfriG2
	 y4Y3tZ2nzAxguNqh17mB1O73OdQzFjIuyrLYYZ1DL4ja/E3Eq8gEABvj6rSgsHs4XM
	 b/ocYKDKaX0og==
Message-ID: <sashiko-outbox-261426@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] arm64: dts: amlogic: s7: add the peripherals
 clock controller
To: "Carlo Caione" <ccaione@baylibre.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261210-upstream-s7-clk-dt-v2-3-1b6840d5905d@baylibre.com>
References: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
 <20261210-upstream-s7-clk-dt-v2-3-1b6840d5905d@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 15:19:36 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIGFybTY0OiBkdHM6IGFtbG9n
aWM6IHM3OiBjbGtjX3BlcmlwaHMgZ2F0ZXMgdW5jbGFpbWVkIHVhcnRfYgogIGJ1cyBjbG9jawot
LQoKY29tbWl0IDdhNDllODA3ZGEwYWRjMThlZTMwMWUwZGZkODRiMmZiMDg0NjRiZTIKQXV0aG9y
OiBDYXJsbyBDYWlvbmUgPGNjYWlvbmVAYmF5bGlicmUuY29tPgoKYXJtNjQ6IGR0czogYW1sb2dp
Yzogczc6IGFkZCB0aGUgcGVyaXBoZXJhbHMgY2xvY2sgY29udHJvbGxlcgoKVGhpcyBjb21taXQg
YWRkcyB0aGUgY2xrY19wZXJpcGhzIHBlcmlwaGVyYWxzIGNsb2NrIGNvbnRyb2xsZXIgbm9kZSB0
bwphbWxvZ2ljLXM3LmR0c2kgZm9yIHRoZSBBbWxvZ2ljIFM3IFNvQyBmYW1pbHkuCgo+IGRpZmYg
LS1naXQgYS9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvYW1sb2dpYy1zNy5kdHNpIGIvYXJj
aC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL2FtbG9naWMtczcuZHRzaQo+IGluZGV4IDc5YmZhMDNj
ZWQ5ZDguLmQ2OTJiNzdhY2QzMjUgMTAwNjQ0Cj4gLS0tIGEvYXJjaC9hcm02NC9ib290L2R0cy9h
bWxvZ2ljL2FtbG9naWMtczcuZHRzaQo+ICsrKyBiL2FyY2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dp
Yy9hbWxvZ2ljLXM3LmR0c2kKPiBAQCAtMTYyLDYgKzE2Miw0MCBAQCBhcGI6IGJ1c0BmZTAwMDAw
MCB7Cj4gIAkJCSNzaXplLWNlbGxzID0gPDI+Owo+ICAJCQlyYW5nZXMgPSA8MHgwIDB4MCAweDAg
MHhmZTAwMDAwMCAweDAgMHg0ODAwMDA+Owo+ICAKPiArCQkJY2xrY19wZXJpcGhzOiBjbG9jay1j
b250cm9sbGVyQDAgewo+ICsJCQkJY29tcGF0aWJsZSA9ICJhbWxvZ2ljLHM3LXBlcmlwaGVyYWxz
LWNsa2MiOwo+ICsJCQkJcmVnID0gPDB4MCAweDAgMHgwIDB4NDljPjsKPiArCQkJCSNjbG9jay1j
ZWxscyA9IDwxPjsKCltTZXZlcml0eTogSGlnaF0KQ2FuIGFkZGluZyBjbGtjX3BlcmlwaHMgd2l0
aG91dCB1cGRhdGluZyB1YXJ0X2IncyBwY2xrIGNhdXNlCmNsa19kaXNhYmxlX3VudXNlZCgpIHRv
IGdhdGUgb2ZmIHRoZSBhY3RpdmUgY29uc29sZSBVQVJUIGFuZCBoYW5nIFM3IGJvYXJkcwphdCBs
YXRlIGJvb3Q/CgpJbiBhbWxvZ2ljLXM3LmR0c2ksIHVhcnRfYiBzdGlsbCBwb2ludHMgaXRzIHBj
bGsgdG8geHRhbCBpbnN0ZWFkIG9mCjwmY2xrY19wZXJpcGhzIENMS0lEX1NZU19VQVJUX0I+LCBz
byBtZXNvbl91YXJ0X3Byb2JlX2Nsb2NrcygpIG5ldmVyIGNsYWltcwpzN19zeXNfdWFydF9iLgoK
SW4gZHJpdmVycy9jbGsvbWVzb24vczctcGVyaXBoZXJhbHMuYywgczdfc3lzX3VhcnRfYiBoYXMg
bmVpdGhlcgpDTEtfSUdOT1JFX1VOVVNFRCBub3IgQ0xLX0lTX0NSSVRJQ0FMLCBzbyBjbGtfZGlz
YWJsZV91bnVzZWQoKSBkaXNhYmxlcyBpdAphdCBsYXRlX2luaXRjYWxsX3N5bmMgb24gYm9hcmRz
IGxpa2UgYW1sb2dpYy1zNy1zODA1eDMtYnAyMDEuZHRzIHdoZXJlCnVhcnRfYiBpcyBzZXJpYWww
LgoKU2hvdWxkIHRoaXMgY29tbWl0IGFsc28gaW5jbHVkZQpkdC1iaW5kaW5ncy9jbG9jay9hbWxv
Z2ljLHM3LXBlcmlwaGVyYWxzLWNsa2MuaCBhbmQgc3dpdGNoIHVhcnRfYidzIHBjbGsgdG8KPCZj
bGtjX3BlcmlwaHMgQ0xLSURfU1lTX1VBUlRfQj4sIHNpbWlsYXIgdG8gODgyZGU4MDBiZjU4ICgi
YXJtNjQ6IGR0czoKYW1sb2dpYzogdDc6IHVzZSB0aGUgcmVhbCBVQVJUIHBjbGsiKT8KCi0tIApT
YXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEy
MTAtdXBzdHJlYW0tczctY2xrLWR0LXYyLTAtMWI2ODQwZDU5MDVkQGJheWxpYnJlLmNvbT9wYXJ0
PTMKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4
LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpo
dHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
