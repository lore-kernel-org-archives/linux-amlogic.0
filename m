Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA5C606A32E
	for <linux-amlogic@archiver.kernel.org>; Fri, 18 Dec 2026 19:15:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qJR9xKFd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6j+ClbT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ed36vQl7l/0ZWwaPTNo+92b5EL6zJrA2QjgmdPt9u0k=; b=qJR9xKFd6G9Ssc+px11AYGuZbe
	CjxSwMhhH68Ul/NsntyCNzEOPnAgKlcZ71r36V3FjeKJelGxb4pbH42pyUXW1aQKZNr5HSrAhKl0S
	7TqnfCpZIPhOzOHjTg7oDs3G/lmmjBAc3u+5/aLsykF6wFrYb1ES4D3iuiIJoikgnReUeaLz+btsN
	4/8J9zlyffAPsFCB90Nms4q6FrSq5oBKNRzWB0lKqI1Xbi0hQ68dsUUw9ejygOONsi1oz01dsmxrN
	7arNRLmfdZXI9TdNv5PZw/AZ1RFaokWP7UWAd+Oo363l6nFp8ljAySVumXX8w+zmJWd5MnwLWOJcJ
	luFZdhvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedQY-00000003VR4-1pfT;
	Fri, 18 Dec 2026 19:15:38 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedQX-00000003VQh-0kHr
	for linux-amlogic@lists.infradead.org;
	Fri, 18 Dec 2026 19:15:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4274D62CFB;
	Fri, 18 Dec 2026 19:15:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA2B21F000E4;
	Fri, 18 Dec 2026 19:15:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621336;
	bh=49J1FCS75U5SJWLuEuYKcD0lbHaMcWI8TJ3QMy1uQ18=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q6j+ClbTggUSvDK1UNYjznHhWiXqOXTClvybjuCaXtq0iQI6eVgUECzBZgWSWxsfZ
	 onhai7XcvSZf0OkcgMROWm7tzBCXYp1UWYiw+dDGBDgB84nfqLc5gQYffRXbqjptr5
	 3/O012hC8u2Mr2L7NNlR8S3CMYji9MY60Aw0QGIYD2isfECf5mqb+96wzgouwJLNVp
	 7Ws9TT7Fpsbm4io4//I31gBoAwtR+3noCxXD59fTegKmqZr0qdBxxp1eGX5WaC0qqA
	 ZY6OTA1I52hSbTFYli/BnyqS8m8yeJxT3UYGHjKflyB/0EiCSdFgnnOJ9Jt7HuGM2O
	 UOfVVuBN14bHw==
Message-ID: <sashiko-outbox-278489@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/9] clk: move the protection a clock carries when it is
 reparented
To: "Jerome Brunet" <jbrunet@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-5-3c515a04a7f4@baylibre.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-5-3c515a04a7f4@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:15:35 +0000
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gY2xrOiB0ZXN0OiBlYXJseSBh
c3NlcnQgYWJvcnQgaW4gb3JwaGFuIHRlc3QgY2F1c2VzIHRlYXJkb3duCiAgV0FSTiBhbmQgVUFG
Ci0tCgpjb21taXQgYzQyZmM5Y2M5YTEzNWE0N2JiY2ZmM2I0MGRlYThiZmZlOTJiNjNkMQpBdXRo
b3I6IEplcm9tZSBCcnVuZXQgPGpicnVuZXRAYmF5bGlicmUuY29tPgoKY2xrOiBtb3ZlIHRoZSBw
cm90ZWN0aW9uIGEgY2xvY2sgY2FycmllcyB3aGVuIGl0IGlzIHJlcGFyZW50ZWQKClRoaXMgY29t
bWl0IG1vdmVzIGNsb2NrIHJhdGUgcHJvdGVjdGlvbiBmcm9tIHRoZSBvbGQgcGFyZW50IHRvIHRo
ZSBuZXcgcGFyZW50CmluIGNsa19yZXBhcmVudCgpIGFuZCBhZGRzIGEgS1VuaXQgdGVzdCBmb3Ig
YW4gYWRvcHRlZCBvcnBoYW4gY2xvY2suCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2Nsay9jbGtf
dGVzdC5jIGIvZHJpdmVycy9jbGsvY2xrX3Rlc3QuYwo+IGluZGV4IDI2ZmU1YWI0YTg3NmUuLmQz
MWFiODdhNTE0N2YgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9jbGsvY2xrX3Rlc3QuYwo+ICsrKyBi
L2RyaXZlcnMvY2xrL2Nsa190ZXN0LmMKPiBAQCAtMTYxMyw2ICsxNjEzLDYzIEBAIHN0YXRpYyBz
dHJ1Y3Qga3VuaXRfc3VpdGUgY2xrX3Bhc3NfdGhyb3VnaF90ZXN0X3N1aXRlID0gewo+ICAJLnRl
c3RfY2FzZXMgPSBjbGtfcGFzc190aHJvdWdoX3Rlc3RfY2FzZXMsCj4gIH07Cj4gIAo+ICsvKgo+
ICsgKiBUZXN0IHRoYXQgdGhlIHByb3RlY3Rpb24gb2YgYW4gb3JwaGFuIGZvbGxvd3MgaXQgdG8g
dGhlIHBhcmVudCBpdCBmaW5kczoKPiArICogb25jZSByZWdpc3RlcmVkLCB0aGF0IHBhcmVudCBj
YW5ub3QgY2hhbmdlIHJhdGUsIGFuZCByZWxlYXNpbmcgdGhlCj4gKyAqIHByb3RlY3Rpb24gcmVs
ZWFzZXMgaXQgb24gdGhlIHBhcmVudCB0b28uCj4gKyAqLwo+ICtzdGF0aWMgdm9pZCBjbGtfcHJv
dGVjdF9yZXBhcmVudF90ZXN0X29ycGhhbl9hZG9wdGVkKHN0cnVjdCBrdW5pdCAqdGVzdCkKPiAr
ewo+ICsJc3RydWN0IGNsa19zaW5nbGVfcGFyZW50X2N0eCAqY3R4Owo+ICsJc3RydWN0IGNsayAq
Y2xrLCAqcGFyZW50Owo+ICsJaW50IHJldDsKPiArCj4gKwljdHggPSBrdW5pdF9remFsbG9jKHRl
c3QsIHNpemVvZigqY3R4KSwgR0ZQX0tFUk5FTCk7Cj4gKwlLVU5JVF9BU1NFUlRfTk9UX05VTEwo
dGVzdCwgY3R4KTsKPiArCj4gKwkvKiBUaGUgY2xvY2sgaXMgYW4gb3JwaGFuOiBpdHMgcGFyZW50
IGlzIG5vdCByZWdpc3RlcmVkICovCj4gKwljdHgtPmh3LmluaXQgPSBDTEtfSFdfSU5JVCgidGVz
dC1jbGsiLCAicGFyZW50LWNsayIsICZlbXB0eV9jbGtfb3BzLCAwKTsKPiArCXJldCA9IGNsa19o
d19yZWdpc3Rlcl9rdW5pdCh0ZXN0LCBOVUxMLCAmY3R4LT5odyk7Cj4gKwlLVU5JVF9BU1NFUlRf
RVEodGVzdCwgcmV0LCAwKTsKPiArCj4gKwkvKiBQcm90ZWN0IHRoZSByYXRlIG9mIHRoZSBvcnBo
YW4gKi8KPiArCWNsayA9IGNsa19od19nZXRfY2xrX2t1bml0KHRlc3QsICZjdHgtPmh3LCBOVUxM
KTsKPiArCUtVTklUX0FTU0VSVF9OT1RfRVJSX09SX05VTEwodGVzdCwgY2xrKTsKPiArCXJldCA9
IGNsa19yYXRlX2V4Y2x1c2l2ZV9nZXQoY2xrKTsKPiArCUtVTklUX0FTU0VSVF9FUSh0ZXN0LCBy
ZXQsIDApOwo+ICsKPiArCS8qIFJlZ2lzdGVyIHRoZSBwYXJlbnQuIFRoZSBvcnBoYW4gbW92ZXMg
YmVsb3cgaXQuICovCj4gKwljdHgtPnBhcmVudF9jdHgucmF0ZSA9IERVTU1ZX0NMT0NLX1JBVEVf
MTsKPiArCWN0eC0+cGFyZW50X2N0eC5ody5pbml0ID0KPiArCQlDTEtfSFdfSU5JVF9OT19QQVJF
TlQoInBhcmVudC1jbGsiLCAmY2xrX2R1bW15X3JhdGVfb3BzLCAwKTsKPiArCXJldCA9IGNsa19o
d19yZWdpc3Rlcl9rdW5pdCh0ZXN0LCBOVUxMLCAmY3R4LT5wYXJlbnRfY3R4Lmh3KTsKPiArCUtV
TklUX0FTU0VSVF9FUSh0ZXN0LCByZXQsIDApOwo+ICsKPiArCS8qIFRoZSBwcm90ZWN0aW9uIGFw
cGxpZXMgdG8gdGhlIHBhcmVudDogaXRzIHJhdGUgY2Fubm90IGNoYW5nZSAqLwo+ICsJcGFyZW50
ID0gY2xrX2h3X2dldF9jbGtfa3VuaXQodGVzdCwgJmN0eC0+cGFyZW50X2N0eC5odywgTlVMTCk7
Cj4gKwlLVU5JVF9BU1NFUlRfTk9UX0VSUl9PUl9OVUxMKHRlc3QsIHBhcmVudCk7Cj4gKwlLVU5J
VF9FWFBFQ1RfRVEodGVzdCwgY2xrX3NldF9yYXRlKHBhcmVudCwgRFVNTVlfQ0xPQ0tfUkFURV8y
KSwgLUVCVVNZKTsKPiArCUtVTklUX0VYUEVDVF9FUSh0ZXN0LCBjbGtfZ2V0X3JhdGUocGFyZW50
KSwgRFVNTVlfQ0xPQ0tfUkFURV8xKTsKPiArCj4gKwkvKiBXaXRob3V0IHRoZSBwcm90ZWN0aW9u
LCB0aGUgcmF0ZSBvZiB0aGUgcGFyZW50IGNhbiBjaGFuZ2UgKi8KPiArCWNsa19yYXRlX2V4Y2x1
c2l2ZV9wdXQoY2xrKTsKCltTZXZlcml0eTogTG93XQpDYW4gYW4gZWFybHkgYXNzZXJ0aW9uIGZh
aWx1cmUgaGVyZSB0cmlnZ2VyIGEgdXNlLWFmdGVyLWZyZWUgb24gcGFyZW50LWNsaydzCmNsa19j
b3JlIGR1cmluZyBLVW5pdCB0ZWFyZG93bj8KCklmIGNsa19od19nZXRfY2xrX2t1bml0KCkgZmFp
bHMgYW5kIEtVTklUX0FTU0VSVF9OT1RfRVJSX09SX05VTEwoKSBhYm9ydHMKYmVmb3JlIGNsa19y
YXRlX2V4Y2x1c2l2ZV9wdXQoY2xrKSwgS1VuaXQgdGVhcnMgZG93biBhY3Rpb25zIGluIHJldmVy
c2UKb3JkZXIsIHVucmVnaXN0ZXJpbmcgcGFyZW50LWNsayBiZWZvcmUgY2FsbGluZyBjbGtfcHV0
KGNsaykuCgpJbiBjbGtfdW5yZWdpc3RlcigpLCBjbGtfY29yZV9zZXRfcGFyZW50X25vbG9jaygp
IGZhaWxzIHdpdGggLUVCVVNZIGJlY2F1c2UKdGVzdC1jbGsgaXMgc3RpbGwgcHJvdGVjdGVkLCBi
dXQgdGhlIGVycm9yIGlzIGlnbm9yZWQgYW5kIHBhcmVudC1jbGsncwpjbGtfY29yZSBpcyBmcmVl
ZCB3aGlsZSB0ZXN0LWNsay0+Y29yZS0+cGFyZW50IHN0aWxsIHBvaW50cyB0byBpdC4KClRlYXJk
b3duIHRoZW4gcnVucyBjbGtfcHV0KGNsaykgLT4gX19jbGtfcHV0KCksIGhpdHRpbmcKV0FSTl9P
TihjbGstPmV4Y2x1c2l2ZV9jb3VudCkgYW5kIGNhbGxpbmcgY2xrX2NvcmVfcmF0ZV91bnByb3Rl
Y3QoKSBvbiB0aGUKZnJlZWQgcGFyZW50IGNsa19jb3JlLgoKTm90ZSB0aGF0IGEgS1VuaXQgY2xl
YW51cCBhY3Rpb24gcmVnaXN0ZXJlZCByaWdodCBhZnRlcgpjbGtfcmF0ZV9leGNsdXNpdmVfZ2V0
KGNsaykgd291bGQgc3RpbGwgcnVuIGFmdGVyIHBhcmVudC1jbGsgaXMgdW5yZWdpc3RlcmVkCmR1
ZSB0byByZXZlcnNlLW9yZGVyIHRlYXJkb3duLCBzbyBjbGtfcmF0ZV9leGNsdXNpdmVfcHV0KGNs
aykgbmVlZHMgdG8gcnVuCmJlZm9yZSBwYXJlbnQtY2xrIGlzIHVucmVnaXN0ZXJlZCBvbiBlcnJv
ciBwYXRocy4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMv
cGF0Y2hzZXQvMjAyNjEyMTgtY2xrLWNjZi1yYW5nZS1maXh1cHMtdjEtMC0zYzUxNWEwNGE3ZjRA
YmF5bGlicmUuY29tP3BhcnQ9NQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0
cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtYW1sb2dpYwo=
