Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A37D5606A31F
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 22:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=de4Dvxju;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cnHYl8Bk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dfqkmRrdx70B9E55dtHumOEUarBwCSWQgVA226hner0=; b=de4Dvxju2HE5sCPLmMGo+JHo84
	Xn8tFlNUqb0HSXxvbnqog7/pJBLZrmAhHDki7jweu8nC0FWs4jRe/qWV/PSa0zmWC7TOAkA31ho5n
	q46ltsY9LlRVo3ivn/M+ikB8PMX1935w2amJUOomyVTY4XH7IkbgoGyrqB6PJttVkaWEjJ2gW4AXa
	oQ+9V02KyOccWgDJ2i8rrb8ptrK9LVsR5QGL3mzw06603dlOBwvWSIqcSVtK8iMpjQvCg0/St66dA
	gfKLRpW4ha9qbp/gh8cnvoALUm6S/7gRWSCSDElcJq2ZjjRNJm5monn789MVIWg2K3sIb6fuJIUvw
	69Zvglxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2ND-00000006YZF-0k6d;
	Wed, 30 Dec 2026 22:42:23 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2NC-00000006YZ2-0eWs
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 22:42:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 68C6744298;
	Wed, 30 Dec 2026 22:42:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26EC81F000DA;
	Wed, 30 Dec 2026 22:42:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798670541;
	bh=NmGX97Kw16ShA9YcwTVgSvUqMjn4mLwJ418tytg7m/c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cnHYl8BkQzjSaufxoUfxGXU8oX3ZoExxAdBRyDhMwRv1q8m0paGQU99miX49cYANd
	 /KCr+pcOrpa/qDejEWpwGT4iOpfbLFpSFph8xsJ7b3uT2d7dLhQALPXztK4uhWS08k
	 idzquUjscU5d0QmlIlb7moTuZ6OP59DT9y66PUhKveGSyJx2E3ERPVmZ/49IfNDlPb
	 1FH17N4XLrP5qStOfETrPIHw4BJKd76MrywsCkpvZIC2239/rBJiLGbHQaY+BAncL8
	 qm4sh2jfwOnIEMVMSpuBsEM+hUvptDrnbBY89hn+CA4koSmUFXoZ3GUQAGxn4nZNaV
	 AFgDuSEy9w0bg==
Message-ID: <sashiko-outbox-293380@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/15] clk: move the protection a clock carries when
 it is reparented
To: "Jerome Brunet" <jbrunet@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-10-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
 <20261230-clk-ccf-range-fixups-v2-10-bfa55375deb0@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 22:42:20 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gY2xrOiB0ZXN0OiBtaXNzaW5n
IGNsa19yYXRlX2V4Y2x1c2l2ZV9wdXQoKSBvbiBlYXJseSBhYm9ydCBpbgogIG9ycGhhbiB0ZXN0
Ci0tCgpjb21taXQgMDQzYzg2NGJhYjNhMTU2YjBkZTk5NTA1MTFmODhjY2Q0MGUyMWM3ZApBdXRo
b3I6IEplcm9tZSBCcnVuZXQgPGpicnVuZXRAYmF5bGlicmUuY29tPgoKY2xrOiBtb3ZlIHRoZSBw
cm90ZWN0aW9uIGEgY2xvY2sgY2FycmllcyB3aGVuIGl0IGlzIHJlcGFyZW50ZWQKClRoaXMgY29t
bWl0IG1vdmVzIHJhdGUgcHJvdGVjdGlvbiBmcm9tIHRoZSBvbGQgcGFyZW50IHRvIHRoZSBuZXcg
cGFyZW50IGluCmNsa19yZXBhcmVudCgpIGFuZCBhZGRzIGEgS1VuaXQgdGVzdCBjb3ZlcmluZyBv
cnBoYW4gYWRvcHRpb24uCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2Nsay9jbGtfdGVzdC5jIGIv
ZHJpdmVycy9jbGsvY2xrX3Rlc3QuYwo+IGluZGV4IDkxNjU2ZjNkOTg3YmYuLjE4NmNjM2JiY2Ux
ZGIgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9jbGsvY2xrX3Rlc3QuYwo+ICsrKyBiL2RyaXZlcnMv
Y2xrL2Nsa190ZXN0LmMKPiBAQCAtMTYyNCw2ICsxNjI0LDYzIEBAIHN0YXRpYyBzdHJ1Y3Qga3Vu
aXRfc3VpdGUgY2xrX3Bhc3NfdGhyb3VnaF90ZXN0X3N1aXRlID0gewoKWyAuLi4gXQoKPiArc3Rh
dGljIHZvaWQgY2xrX3Byb3RlY3RfcmVwYXJlbnRfdGVzdF9vcnBoYW5fYWRvcHRlZChzdHJ1Y3Qg
a3VuaXQgKnRlc3QpCj4gK3sKClsgLi4uIF0KCj4gKwkvKiBQcm90ZWN0IHRoZSByYXRlIG9mIHRo
ZSBvcnBoYW4gKi8KPiArCWNsayA9IGNsa19od19nZXRfY2xrX2t1bml0KHRlc3QsICZjdHgtPmh3
LCBOVUxMKTsKPiArCUtVTklUX0FTU0VSVF9OT1RfRVJSX09SX05VTEwodGVzdCwgY2xrKTsKPiAr
CXJldCA9IGNsa19yYXRlX2V4Y2x1c2l2ZV9nZXQoY2xrKTsKPiArCUtVTklUX0FTU0VSVF9FUSh0
ZXN0LCByZXQsIDApOwo+ICsKPiArCS8qIFJlZ2lzdGVyIHRoZSBwYXJlbnQuIFRoZSBvcnBoYW4g
bW92ZXMgYmVsb3cgaXQuICovCj4gKwljdHgtPnBhcmVudF9jdHgucmF0ZSA9IERVTU1ZX0NMT0NL
X1JBVEVfMTsKPiArCWN0eC0+cGFyZW50X2N0eC5ody5pbml0ID0KPiArCQlDTEtfSFdfSU5JVF9O
T19QQVJFTlQoInBhcmVudC1jbGsiLCAmY2xrX2R1bW15X3JhdGVfb3BzLCAwKTsKPiArCXJldCA9
IGNsa19od19yZWdpc3Rlcl9rdW5pdCh0ZXN0LCBOVUxMLCAmY3R4LT5wYXJlbnRfY3R4Lmh3KTsK
PiArCUtVTklUX0FTU0VSVF9FUSh0ZXN0LCByZXQsIDApOwo+ICsKPiArCS8qIFRoZSBwcm90ZWN0
aW9uIGFwcGxpZXMgdG8gdGhlIHBhcmVudDogaXRzIHJhdGUgY2Fubm90IGNoYW5nZSAqLwo+ICsJ
cGFyZW50ID0gY2xrX2h3X2dldF9jbGtfa3VuaXQodGVzdCwgJmN0eC0+cGFyZW50X2N0eC5odywg
TlVMTCk7Cj4gKwlLVU5JVF9BU1NFUlRfTk9UX0VSUl9PUl9OVUxMKHRlc3QsIHBhcmVudCk7Cj4g
KwlLVU5JVF9FWFBFQ1RfRVEodGVzdCwgY2xrX3NldF9yYXRlKHBhcmVudCwgRFVNTVlfQ0xPQ0tf
UkFURV8yKSwgLUVCVVNZKTsKPiArCUtVTklUX0VYUEVDVF9FUSh0ZXN0LCBjbGtfZ2V0X3JhdGUo
cGFyZW50KSwgRFVNTVlfQ0xPQ0tfUkFURV8xKTsKPiArCj4gKwkvKiBXaXRob3V0IHRoZSBwcm90
ZWN0aW9uLCB0aGUgcmF0ZSBvZiB0aGUgcGFyZW50IGNhbiBjaGFuZ2UgKi8KPiArCWNsa19yYXRl
X2V4Y2x1c2l2ZV9wdXQoY2xrKTsKCltTZXZlcml0eTogTG93XQpDYW4gYW4gZWFybHkgYXNzZXJ0
aW9uIGZhaWx1cmUgaGVyZSBsZWF2ZSBjbGsgcHJvdGVjdGVkIGR1cmluZyB0ZWFyZG93bj8KCklm
IGNsa19od19nZXRfY2xrX2t1bml0KCkgZmFpbHMgYW5kIEtVTklUX0FTU0VSVF9OT1RfRVJSX09S
X05VTEwoKSBhYm9ydHMKYmVmb3JlIGNsa19yYXRlX2V4Y2x1c2l2ZV9wdXQoY2xrKSwgS1VuaXQg
dGVhcmRvd24gdW5yZWdpc3RlcnMgcGFyZW50LWNsawpmaXJzdC4gIGNsa191bnJlZ2lzdGVyKCkg
aWdub3JlcyAtRUJVU1kgZnJvbSBjbGtfY29yZV9zZXRfcGFyZW50X25vbG9jaygpCmFuZCBmcmVl
cyBwYXJlbnQtY2xrLT5jb3JlIHdoaWxlIHRlc3QtY2xrIHN0aWxsIHBvaW50cyB0byBpdC4KClRl
YXJkb3duIHRoZW4gcnVucyBjbGtfcHV0KGNsaykgLT4gX19jbGtfcHV0KCksIGhpdHRpbmcKV0FS
Tl9PTihjbGstPmV4Y2x1c2l2ZV9jb3VudCkgYW5kIGNhbGxpbmcgY2xrX2NvcmVfcmF0ZV91bnBy
b3RlY3QoKSwgd2hpY2gKZm9sbG93cyBjb3JlLT5wYXJlbnQgaW50byB0aGUgZnJlZWQgcGFyZW50
LWNsay0+Y29yZSAodXNlLWFmdGVyLWZyZWUpLgoKUmVsZWFzaW5nIHRoZSBwcm90ZWN0aW9uIGJl
Zm9yZSBhYm9ydGluZyBvbiBlcnJvciBwYXRocyBhdm9pZHMgdGhpcyAoYQpLVW5pdCBhY3Rpb24g
cmVnaXN0ZXJlZCByaWdodCBhZnRlciBjbGtfcmF0ZV9leGNsdXNpdmVfZ2V0KCkgd291bGQgc3Rp
bGwKcnVuIGFmdGVyIHBhcmVudC1jbGsgaXMgdW5yZWdpc3RlcmVkKS4KCi0tIApTYXNoaWtvIEFJ
IHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMzAtY2xrLWNj
Zi1yYW5nZS1maXh1cHMtdjItMC1iZmE1NTM3NWRlYjBAYmF5bGlicmUuY29tP3BhcnQ9MTAKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9n
aWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8v
bGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
