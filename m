Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA0E606A6B9
	for <linux-amlogic@archiver.kernel.org>; Fri, 18 Dec 2026 19:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q8d0XtD3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7O613G3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EQNfkjRg9rR5sf6twr/HAAplwW4Q3G7IN+uthH1un54=; b=Q8d0XtD3Csw0t19ZlF+5QerG5q
	72OYkHYY/c3eUbmBmUlhzpPsLKammZt9Ld2EPQDNyywkv1gg1YrDDTUP8dquSTcJSige9QZl52Uqb
	acUpqkIP7+fg+KL19rZp5FaSEa80a0aSY8tDDweez+Ob9ZYBT7CgUonakVKVXTvJACQH0AraFogYK
	OxeKwcAM33+DILRyUve/cJKojZQFrgp2tX4VQ7CEi9w2vjF7Fe0AZZA6EL7eEIJJDtNiocMtyYfKq
	qdRBQKGpIEN8EAsUtApnr1RAy5hR9iS6wI8SG6P9Q2Goh9vkAgh9G8CS7grj9blH27TwEKBwRgPfO
	adgP9IRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedUq-00000003WGR-2NJC;
	Fri, 18 Dec 2026 19:20:04 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedUp-00000003WGA-33JO
	for linux-amlogic@lists.infradead.org;
	Fri, 18 Dec 2026 19:20:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1BB4462E40;
	Fri, 18 Dec 2026 19:20:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CD811F000DB;
	Fri, 18 Dec 2026 19:20:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621602;
	bh=LdSL0D+wPJl8c39eb8UABiOUXUp63rRykJXhLKCj1rI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H7O613G3rX2uYSQ/gbzuXg2b+fh1oOGLPuaEHjgmNVGdc22o3dkLWyngSuU0kBw5F
	 JuOQXIknq+OzibphPaoZlYD53T4UaKPXqVQgl6r/aI7lreAfaAdyyPxfop6stEahHc
	 H15OGIMKLILcOzAgBk4JkC30Ozr2zl+zy8oxBrIKpMEag7TlBMx0sbHpY+hUZo5aLA
	 uTJM4uoX/0DrHElMLMW+nPaL6XWWyU+u3IIdkCE5JEKxAjQykm/9qwbYYsumekaDON
	 +S7aUE9NtpvAL6w7drcap1NJyybn8lITSNDqOP9RQCOeGDep57l7eBVh2bllM1haiv
	 BrDnvSSsagyyw==
Message-ID: <sashiko-outbox-278499@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/9] clk: apply the range of pass-through clocks in
 clk_set_rate()
To: "Jerome Brunet" <jbrunet@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-1-3c515a04a7f4@baylibre.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-1-3c515a04a7f4@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:20:02 +0000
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtMb3ddIGNsazogbWlzc2luZyBGaXhl
cyB0cmFpbGVyIGZvciBwYXNzLXRocm91Z2ggcmF0ZSByYW5nZSBidWcgZml4Ci0gW0xvd10gY2xr
OiB1bmNoZWNrZWQgRVJSX1BUUiBmcm9tIGNsa19od19nZXRfY2xrX2t1bml0KCkgaW4KICBwYXNz
LXRocm91Z2ggdGVzdHMKLS0KCmNvbW1pdCBlNjUwZDgxNTM4ZjVjYjQ0Yzg0MDdlN2IzYmY3ODMw
YzMxZGVjMjZlCkF1dGhvcjogSmVyb21lIEJydW5ldCA8amJydW5ldEBiYXlsaWJyZS5jb20+Cgo+
IGNsazogYXBwbHkgdGhlIHJhbmdlIG9mIHBhc3MtdGhyb3VnaCBjbG9ja3MgaW4gY2xrX3NldF9y
YXRlKCkKPgo+IEEgcGFzcy10aHJvdWdoIGNsb2NrIGhhcyBubyBkZXRlcm1pbmVfcmF0ZSgpIGFu
ZCBwcm9wYWdhdGVzIHJhdGUKPiByZXF1ZXN0cyB0byBpdHMgcGFyZW50LiBUaGUgZnJhbWV3b3Jr
IGV4cGVjdHMgc3VjaCBhIGNsb2NrIHRvIHJ1biBhdCB0aGUKPiByYXRlIG9mIGl0cyBwYXJlbnQu
IFRodXMgdGhlIHJhdGUgcmFuZ2Ugb2YgdGhlIGNsb2NrIGFsc28gYXBwbGllcyB0byB0aGUKPiBw
YXJlbnQuCj4KPiBjbGtfcm91bmRfcmF0ZSgpIHNlbmRzIHRoaXMgcmFuZ2UgdG8gdGhlIHBhcmVu
dCB3aXRoCj4gY2xrX2NvcmVfZm9yd2FyZF9yYXRlX3JlcSgpLiBjbGtfY2FsY19uZXdfcmF0ZXMo
KSBzZW5kcyBvbmx5IHRoZSByYXRlLgo+IEFzIGEgcmVzdWx0LCBjbGtfc2V0X3JhdGUoKSBjYW4g
c2V0IGEgcmF0ZSB0aGF0IGlzIG5vdCBpbiB0aGUgcmFuZ2Ugb2YKPiB0aGUgcGFzcy10aHJvdWdo
IGNsb2NrLiBjbGtfcm91bmRfcmF0ZSgpIG5ldmVyIHJldHVybnMgc3VjaCBhIHJhdGUuCj4KPiBG
b3J3YXJkIHRoZSByYXRlIHJlcXVlc3QgdGhyb3VnaCBwYXNzLXRocm91Z2ggY2xvY2tzIGluIGNs
a19zZXRfcmF0ZSgpLAo+IGFzIGNsa19yb3VuZF9yYXRlKCkgZG9lcy4gVGhlIGZpcnN0IGNsb2Nr
IHRoYXQgY2FuIHJvdW5kIHRoZSByYXRlIHRoZW4KPiBnZXRzIHRoZSBhY2N1bXVsYXRlZCByYW5n
ZS4KPgo+IGNsa19zZXRfcmF0ZSgpIG5vdyByZXR1cm5zIC1FSU5WQUwgaWYgdGhhdCBjbG9jayBj
YW5ub3Qgcm91bmQgdG8gYSByYXRlCj4gaW4gdGhpcyByYW5nZS4KPgo+IFNpZ25lZC1vZmYtYnk6
IEplcm9tZSBCcnVuZXQgPGpicnVuZXRAYmF5bGlicmUuY29tPgoKW1NldmVyaXR5OiBMb3ddClRo
aXMgZml4ZXMgYSBidWcgd2hlcmUgY2xrX3NldF9yYXRlKCkgaWdub3JlZCByYXRlIGNvbnN0cmFp
bnRzIG9uCnBhc3MtdGhyb3VnaCBjbG9ja3MuICBTaG91bGQgdGhpcyBpbmNsdWRlOgoKICBGaXhl
czogMWM4ZTYwMDQ0MGM3ICgiY2xrOiBBZGQgcmF0ZSBjb25zdHJhaW50cyB0byBjbG9ja3MiKQoK
WyAuLi4gXQoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9jbGsvY2xrX3Rlc3QuYyBiL2RyaXZlcnMv
Y2xrL2Nsa190ZXN0LmMKPiBpbmRleCAwNTA1ZWQzNTdiMjBmLi42OWUwYjM4YWE4ZjAzIDEwMDY0
NAo+IC0tLSBhL2RyaXZlcnMvY2xrL2Nsa190ZXN0LmMKPiArKysgYi9kcml2ZXJzL2Nsay9jbGtf
dGVzdC5jCgpbIC4uLiBdCgo+ICtzdGF0aWMgdm9pZCBjbGtfcGFzc190aHJvdWdoX3Rlc3Rfc2V0
X3JhdGVfcmFuZ2Uoc3RydWN0IGt1bml0ICp0ZXN0KQo+ICt7Cj4gKwlzdHJ1Y3QgY2xrX3Npbmds
ZV9wYXJlbnRfdHdvX2x2bF9jdHggKmN0eCA9IHRlc3QtPnByaXY7Cj4gKwlzdHJ1Y3QgY2xrICpj
bGsgPSBjbGtfaHdfZ2V0X2Nsa19rdW5pdCh0ZXN0LCAmY3R4LT5wYXJlbnRfY3R4Lmh3LCBOVUxM
KTsKPiArCWxvbmcgcm91bmRlZDsKPiArCWludCByZXQ7Cj4gKwo+ICsJLyogT25seSB0aGUgcGFz
cy10aHJvdWdoIGNsb2NrIGhhcyBhIHJhbmdlLCB0aGUgcm9vdCBoYXMgbm9uZSAqLwo+ICsJcmV0
ID0gY2xrX3NldF9yYXRlX3JhbmdlKGNsaywgRFVNTVlfQ0xPQ0tfSU5JVF9SQVRFLCBEVU1NWV9D
TE9DS19SQVRFXzEpOwoKWyAuLi4gXQoKPiArc3RhdGljIHZvaWQgY2xrX3Bhc3NfdGhyb3VnaF90
ZXN0X3NldF9yYXRlX3JhbmdlX2JlbG93KHN0cnVjdCBrdW5pdCAqdGVzdCkKPiArewo+ICsJc3Ry
dWN0IGNsa19zaW5nbGVfcGFyZW50X3R3b19sdmxfY3R4ICpjdHggPSB0ZXN0LT5wcml2Owo+ICsJ
c3RydWN0IGNsayAqcGFyZW50ID0gY2xrX2h3X2dldF9jbGtfa3VuaXQodGVzdCwgJmN0eC0+cGFy
ZW50X2N0eC5odywgTlVMTCk7Cj4gKwlzdHJ1Y3QgY2xrICpjbGsgPSBjbGtfaHdfZ2V0X2Nsa19r
dW5pdCh0ZXN0LCAmY3R4LT5odywgTlVMTCk7Cj4gKwlpbnQgcmV0Owo+ICsKPiArCS8qIFRoZSBy
YW5nZSBpcyBvbiB0aGUgbWlkZGxlIGNsb2NrLCBiZXR3ZWVuIHRoZSBsZWFmIGFuZCB0aGUgcm9v
dCAqLwo+ICsJcmV0ID0gY2xrX3NldF9yYXRlX3JhbmdlKHBhcmVudCwgRFVNTVlfQ0xPQ0tfSU5J
VF9SQVRFLAo+ICsJCQkJIERVTU1ZX0NMT0NLX1JBVEVfMSk7CgpbU2V2ZXJpdHk6IExvd10KQ2Fu
IGNsa19od19nZXRfY2xrX2t1bml0KCkgcmV0dXJuIGFuIEVSUl9QVFIgaGVyZT8gIElmIGNsa19o
d19jcmVhdGVfY2xrKCkKb3Iga3VuaXRfYWRkX2FjdGlvbl9vcl9yZXNldCgpIGZhaWxzIHdpdGgg
LUVOT01FTSwgaXQgcmV0dXJucyBhbiBFUlJfUFRSCmluc3RlYWQgb2YgYXNzZXJ0aW5nLgoKTmVp
dGhlciBjbGtfc2V0X3JhdGVfcmFuZ2UoKSBub3IgY2xrX3NldF9yYXRlKCkgY2hlY2tzIElTX0VS
UihjbGspLCBzbwpwYXNzaW5nIGFuIGVycm9yIHBvaW50ZXIgZGVyZWZlcmVuY2VzIGNsay0+Y29y
ZSBvciBjbGstPmV4Y2x1c2l2ZV9jb3VudAphbmQgdHJpZ2dlcnMgYSBrZXJuZWwgb29wcyBpbnN0
ZWFkIG9mIGEgS1VuaXQgZmFpbHVyZS4gIENoZWNraW5nIGVhY2gKcmV0dXJuZWQgY2xrIHdpdGgg
S1VOSVRfQVNTRVJUX05PVF9FUlJfT1JfTlVMTCgpIHdvdWxkIHByZXZlbnQgdGhpcy4KCi0tIApT
YXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEy
MTgtY2xrLWNjZi1yYW5nZS1maXh1cHMtdjEtMC0zYzUxNWEwNGE3ZjRAYmF5bGlicmUuY29tP3Bh
cnQ9MQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGlu
dXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3Jn
Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dp
Ywo=
