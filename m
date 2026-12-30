Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F0A606A31F
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 19:39:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YDD5k1GW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=W46tBpbi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vWlqDHzl4W5MERvcz5ZlPAv0xsJKrXORy3BHAnNF6EE=; b=YDD5k1GWTS2pVB09+7wisreiH9
	xNm34jwSmcXa3cc1Kv5TL5ovskPDRrvRPD53Rh5Opti7LNB0N6XGgueiedI0QVwv1VkkfH+Um0pcQ
	JSYK6Nzf1s9r3JetZgKLTMhWiOlcmfG/EsM2BnHtkv713Yg5yVJm4/Osd44v6Nh1Q54TO7Kj2ZB1c
	d9r07TK9xt1WOqcyPFcysjkYMk0jkARiW7nXpGRx52Nn12kDSYeOgE++VQWuE9L5Bm4eFFFQ3Ibx8
	c0E5kedqjFaCn1VerE1w3DckMJjFj7BlPGrJ3NbG4qHz2oX9RVF9P4hT1RVeCXC9N2+guECxMI618
	yEVbBl2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizW8-00000006JTB-11Fb;
	Wed, 30 Dec 2026 19:39:24 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizW4-00000006JSf-1UUI
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 19:39:22 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4f151f8c807so4418787f8f.3
        for <linux-amlogic@lists.infradead.org>; Wed, 30 Dec 2026 11:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798659558; x=1799264358; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GQg5an8jOFSe/oXs6y72QzBN9a+UH4ryun1Z7vM2pFQ=;
        b=W46tBpbiXtaeT7dRnUyRhFuTkZAnv2SUZOY3N5el8qCr6NM5be8kkWBvIOt0Lc2Co/
         A1WTVhMeUXwZQRX2HEOhpruHxDUWRmcBlgityete9MipAFYsaPt8KtOPfEvm2AuYO9Dr
         +0UtBD8V2jhh1PhxkIw64FarA4NLs6o5mGYKEbOLde8U8Kx5nSwhduQyfbAzjdrjWpHA
         oVuxE6xPFcOqB10nh0hao06rfP9Dgpfn1H6Eh18APOWwFToBIn/9V0G+auQ7dLeinCBv
         hCsA35zYnFobX/wv9vY++pVJDz4ApNszG3PdDDDg8EgOhlZEYWfYIR6PVRvkT4qHWNyb
         my1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659558; x=1799264358;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GQg5an8jOFSe/oXs6y72QzBN9a+UH4ryun1Z7vM2pFQ=;
        b=oeEmud32PVWr1WoYLO1iMDoZ7+7+3RL0qraj/augsj0tfspnDBPOvwMp/CTY48DkCA
         TFzXZCb0EhLwf2nPQIrnN9/oqv2iD6rndkof2m9AC0Eam6YaWMr7oUFYRdsZmk4ad1TJ
         EVGTnBXPTrUdjcRBj9pqXXwqjTW/1rcWlQr4dEvh7zwwz1nLfBlUdCr+Dwz+NS5/dFna
         g/NZiw/xeT1/iu9RT6JGnNklsTRzBmHoIvGqx7vpjzaSDvaTC0hW+qxcMmFv0h1xKIFK
         kcK3xeug+BeniukpqL7M6gx0zbT4I/AIiXHsjYTLvKB22rbpqjfzXlWXws8XHhCmjRHR
         r+NQ==
X-Forwarded-Encrypted: i=1; AL+hErGQ+1gPn55MRdkL8FsRU8iC2gaPe0DVKlXXFXWb9t2E3Mx2JEsgzaCcUCKmUFZ1yhnXu/kcuPPtcf0dVBi8@lists.infradead.org
X-Gm-Message-State: AB4q+uE74Z6baidz5s0p9/kH/AGS4Kdb6eDOSl20lkFL5J0USwv0PTRO
	sbgzcpYf5+aEfPd6cHtWyv5if4bwa3BOWB6O/wUTIl0c32B2ODjMXmVdNRwvwau7SX8=
X-Gm-Gg: AZFdTZdPoB5ZTbHAsPkLmUhW50AYLUZxpQHAybwq5l7qPghbNtEt7ZD//kWUmFpUP1T
	ZxbQFP6aflzp9cn2OQjAPTfS9ri/iev+XRsplIv3uLEmMuZBi9iVOVhZRKYt5wj2mp6aA8b/ckc
	S5+1QE3XgS6FKFgLx1gJqdyFCNotlEFI0wA5BaLzoo3cOb5fWSxZFj2rUO2LGzC6NHW3DxZsuMY
	MHh9h/ayb1arvvrzA328RJzJLFqdhu4gngWkCviOTrnOWm4nGlVBD4iFmymFgZhPu4HmR3xL8HQ
	iN1Gsf3h5h+Eq6mFiXRisDt5CZoBjmyqY8tYeBo5CVAEspBu1eRkzLsEwzWX6W1bIuc4Y3Rl2JT
	vdf2yoEifpMC/frr0b5Oq84yTdkGh2UEXdoWURa44DQU7jJq4jzdRh96/rO1sQJA2UDN77WVWO7
	bbAGuIHnUuk75wAleou24mhPVLeuQC6F67c3FTmWUFVKzK/NtaLvF81H8JAY5yMtsPQiXTbKj9a
	0va4OHNhjTO/SXZbLrUApsDr3wdhHT2O7mjwqGa5gXp1zAmz0b/6Q8Wl3qgKo8s2ilUUR/90Zwc
	oL3yAAAJkTTQDBBCdQc6IloeLI6idsHMsPX7oyqrQI2Vcm7MHbmyXVk84NLO4Z6sN7lTIA==
X-Received: by 2002:a05:6000:2f82:b0:4ee:6878:e2ea with SMTP id ffacd0b85a97d-4f00dbfda41mr41239531f8f.31.1798659558506;
        Wed, 30 Dec 2026 11:39:18 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm66381291f8f.38.2026.12.30.11.39.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:39:17 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 neil.armstrong@linaro.org
Subject: Re: [PATCH 5/9] clk: move the protection a clock carries when it is
 reparented
In-Reply-To: <sashiko-outbox-278489@kernel.org>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-5-3c515a04a7f4@baylibre.com>
 <sashiko-outbox-278489@kernel.org>
Date: Wed, 30 Dec 2026 20:39:16 +0100
Message-ID: <1jy096r21n.fsf@starbuckisacylon.baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_113920_422410_3617892A 
X-CRM114-Status: GOOD (  22.19  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpIDE4IERlYyAyMDI2IGF0IDE5OjE1LCBzYXNoaWtvLWJvdEBrZXJuZWwub3JnIHdyb3Rl
OgoKPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBm
b3VuZCAxIHBvdGVudGlhbAo+IGlzc3VlIHRvIGNvbnNpZGVyOgo+IC0gW0xvd10gY2xrOiB0ZXN0
OiBlYXJseSBhc3NlcnQgYWJvcnQgaW4gb3JwaGFuIHRlc3QgY2F1c2VzIHRlYXJkb3duCj4gICBX
QVJOIGFuZCBVQUYKPiAtLQo+Cj4gY29tbWl0IGM0MmZjOWNjOWExMzVhNDdiYmNmZjNiNDBkZWE4
YmZmZTkyYjYzZDEKPiBBdXRob3I6IEplcm9tZSBCcnVuZXQgPGpicnVuZXRAYmF5bGlicmUuY29t
Pgo+Cj4gY2xrOiBtb3ZlIHRoZSBwcm90ZWN0aW9uIGEgY2xvY2sgY2FycmllcyB3aGVuIGl0IGlz
IHJlcGFyZW50ZWQKPgo+IFRoaXMgY29tbWl0IG1vdmVzIGNsb2NrIHJhdGUgcHJvdGVjdGlvbiBm
cm9tIHRoZSBvbGQgcGFyZW50IHRvIHRoZSBuZXcgcGFyZW50Cj4gaW4gY2xrX3JlcGFyZW50KCkg
YW5kIGFkZHMgYSBLVW5pdCB0ZXN0IGZvciBhbiBhZG9wdGVkIG9ycGhhbiBjbG9jay4KPgo+PiBk
aWZmIC0tZ2l0IGEvZHJpdmVycy9jbGsvY2xrX3Rlc3QuYyBiL2RyaXZlcnMvY2xrL2Nsa190ZXN0
LmMKPj4gaW5kZXggMjZmZTVhYjRhODc2ZS4uZDMxYWI4N2E1MTQ3ZiAxMDA2NDQKPj4gLS0tIGEv
ZHJpdmVycy9jbGsvY2xrX3Rlc3QuYwo+PiArKysgYi9kcml2ZXJzL2Nsay9jbGtfdGVzdC5jCj4+
IEBAIC0xNjEzLDYgKzE2MTMsNjMgQEAgc3RhdGljIHN0cnVjdCBrdW5pdF9zdWl0ZSBjbGtfcGFz
c190aHJvdWdoX3Rlc3Rfc3VpdGUgPSB7Cj4+ICAJLnRlc3RfY2FzZXMgPSBjbGtfcGFzc190aHJv
dWdoX3Rlc3RfY2FzZXMsCj4+ICB9Owo+PiAgCj4+ICsvKgo+PiArICogVGVzdCB0aGF0IHRoZSBw
cm90ZWN0aW9uIG9mIGFuIG9ycGhhbiBmb2xsb3dzIGl0IHRvIHRoZSBwYXJlbnQgaXQgZmluZHM6
Cj4+ICsgKiBvbmNlIHJlZ2lzdGVyZWQsIHRoYXQgcGFyZW50IGNhbm5vdCBjaGFuZ2UgcmF0ZSwg
YW5kIHJlbGVhc2luZyB0aGUKPj4gKyAqIHByb3RlY3Rpb24gcmVsZWFzZXMgaXQgb24gdGhlIHBh
cmVudCB0b28uCj4+ICsgKi8KPj4gK3N0YXRpYyB2b2lkIGNsa19wcm90ZWN0X3JlcGFyZW50X3Rl
c3Rfb3JwaGFuX2Fkb3B0ZWQoc3RydWN0IGt1bml0ICp0ZXN0KQo+PiArewo+PiArCXN0cnVjdCBj
bGtfc2luZ2xlX3BhcmVudF9jdHggKmN0eDsKPj4gKwlzdHJ1Y3QgY2xrICpjbGssICpwYXJlbnQ7
Cj4+ICsJaW50IHJldDsKPj4gKwo+PiArCWN0eCA9IGt1bml0X2t6YWxsb2ModGVzdCwgc2l6ZW9m
KCpjdHgpLCBHRlBfS0VSTkVMKTsKPj4gKwlLVU5JVF9BU1NFUlRfTk9UX05VTEwodGVzdCwgY3R4
KTsKPj4gKwo+PiArCS8qIFRoZSBjbG9jayBpcyBhbiBvcnBoYW46IGl0cyBwYXJlbnQgaXMgbm90
IHJlZ2lzdGVyZWQgKi8KPj4gKwljdHgtPmh3LmluaXQgPSBDTEtfSFdfSU5JVCgidGVzdC1jbGsi
LCAicGFyZW50LWNsayIsICZlbXB0eV9jbGtfb3BzLCAwKTsKPj4gKwlyZXQgPSBjbGtfaHdfcmVn
aXN0ZXJfa3VuaXQodGVzdCwgTlVMTCwgJmN0eC0+aHcpOwo+PiArCUtVTklUX0FTU0VSVF9FUSh0
ZXN0LCByZXQsIDApOwo+PiArCj4+ICsJLyogUHJvdGVjdCB0aGUgcmF0ZSBvZiB0aGUgb3JwaGFu
ICovCj4+ICsJY2xrID0gY2xrX2h3X2dldF9jbGtfa3VuaXQodGVzdCwgJmN0eC0+aHcsIE5VTEwp
Owo+PiArCUtVTklUX0FTU0VSVF9OT1RfRVJSX09SX05VTEwodGVzdCwgY2xrKTsKPj4gKwlyZXQg
PSBjbGtfcmF0ZV9leGNsdXNpdmVfZ2V0KGNsayk7Cj4+ICsJS1VOSVRfQVNTRVJUX0VRKHRlc3Qs
IHJldCwgMCk7Cj4+ICsKPj4gKwkvKiBSZWdpc3RlciB0aGUgcGFyZW50LiBUaGUgb3JwaGFuIG1v
dmVzIGJlbG93IGl0LiAqLwo+PiArCWN0eC0+cGFyZW50X2N0eC5yYXRlID0gRFVNTVlfQ0xPQ0tf
UkFURV8xOwo+PiArCWN0eC0+cGFyZW50X2N0eC5ody5pbml0ID0KPj4gKwkJQ0xLX0hXX0lOSVRf
Tk9fUEFSRU5UKCJwYXJlbnQtY2xrIiwgJmNsa19kdW1teV9yYXRlX29wcywgMCk7Cj4+ICsJcmV0
ID0gY2xrX2h3X3JlZ2lzdGVyX2t1bml0KHRlc3QsIE5VTEwsICZjdHgtPnBhcmVudF9jdHguaHcp
Owo+PiArCUtVTklUX0FTU0VSVF9FUSh0ZXN0LCByZXQsIDApOwo+PiArCj4+ICsJLyogVGhlIHBy
b3RlY3Rpb24gYXBwbGllcyB0byB0aGUgcGFyZW50OiBpdHMgcmF0ZSBjYW5ub3QgY2hhbmdlICov
Cj4+ICsJcGFyZW50ID0gY2xrX2h3X2dldF9jbGtfa3VuaXQodGVzdCwgJmN0eC0+cGFyZW50X2N0
eC5odywgTlVMTCk7Cj4+ICsJS1VOSVRfQVNTRVJUX05PVF9FUlJfT1JfTlVMTCh0ZXN0LCBwYXJl
bnQpOwo+PiArCUtVTklUX0VYUEVDVF9FUSh0ZXN0LCBjbGtfc2V0X3JhdGUocGFyZW50LCBEVU1N
WV9DTE9DS19SQVRFXzIpLCAtRUJVU1kpOwo+PiArCUtVTklUX0VYUEVDVF9FUSh0ZXN0LCBjbGtf
Z2V0X3JhdGUocGFyZW50KSwgRFVNTVlfQ0xPQ0tfUkFURV8xKTsKPj4gKwo+PiArCS8qIFdpdGhv
dXQgdGhlIHByb3RlY3Rpb24sIHRoZSByYXRlIG9mIHRoZSBwYXJlbnQgY2FuIGNoYW5nZSAqLwo+
PiArCWNsa19yYXRlX2V4Y2x1c2l2ZV9wdXQoY2xrKTsKPgo+IFtTZXZlcml0eTogTG93XQo+IENh
biBhbiBlYXJseSBhc3NlcnRpb24gZmFpbHVyZSBoZXJlIHRyaWdnZXIgYSB1c2UtYWZ0ZXItZnJl
ZSBvbiBwYXJlbnQtY2xrJ3MKPiBjbGtfY29yZSBkdXJpbmcgS1VuaXQgdGVhcmRvd24/CgpUaGlz
IG5lZWRzIGFuIGFsbG9jYXRpb24gZmFpbHVyZSwgaW4gYSB0ZXN0IHRoYXQgaGFzIHRoZW4gYWxy
ZWFkeSBmYWlsZWQuIEkKbGVmdCB0aGUgdGVzdCBhcyBpdCBpcy4KClRoZSBjYXVzZSBpcyBpbiB0
aGUgY29yZTogY2xrX3VucmVnaXN0ZXIoKSBpZ25vcmVzIHRoYXQgYSBjaGlsZCBjYW4gcmVmdXNl
IHRvCmxlYXZlIGl0cyBwYXJlbnQuIFRoaXMgcHJlZGF0ZXMgdGhlIHNlcmllcy4gdjIgYWRkcyBh
IHdhcm5pbmcgd2hlbiBpdCBoYXBwZW5zLgpBIHByb3BlciBzb2x1dGlvbiBpcyBhIHNlcGFyYXRl
IHRvcGljLgoKPgo+IElmIGNsa19od19nZXRfY2xrX2t1bml0KCkgZmFpbHMgYW5kIEtVTklUX0FT
U0VSVF9OT1RfRVJSX09SX05VTEwoKSBhYm9ydHMKPiBiZWZvcmUgY2xrX3JhdGVfZXhjbHVzaXZl
X3B1dChjbGspLCBLVW5pdCB0ZWFycyBkb3duIGFjdGlvbnMgaW4gcmV2ZXJzZQo+IG9yZGVyLCB1
bnJlZ2lzdGVyaW5nIHBhcmVudC1jbGsgYmVmb3JlIGNhbGxpbmcgY2xrX3B1dChjbGspLgo+Cj4g
SW4gY2xrX3VucmVnaXN0ZXIoKSwgY2xrX2NvcmVfc2V0X3BhcmVudF9ub2xvY2soKSBmYWlscyB3
aXRoIC1FQlVTWSBiZWNhdXNlCj4gdGVzdC1jbGsgaXMgc3RpbGwgcHJvdGVjdGVkLCBidXQgdGhl
IGVycm9yIGlzIGlnbm9yZWQgYW5kIHBhcmVudC1jbGsncwo+IGNsa19jb3JlIGlzIGZyZWVkIHdo
aWxlIHRlc3QtY2xrLT5jb3JlLT5wYXJlbnQgc3RpbGwgcG9pbnRzIHRvIGl0Lgo+Cj4gVGVhcmRv
d24gdGhlbiBydW5zIGNsa19wdXQoY2xrKSAtPiBfX2Nsa19wdXQoKSwgaGl0dGluZwo+IFdBUk5f
T04oY2xrLT5leGNsdXNpdmVfY291bnQpIGFuZCBjYWxsaW5nIGNsa19jb3JlX3JhdGVfdW5wcm90
ZWN0KCkgb24gdGhlCj4gZnJlZWQgcGFyZW50IGNsa19jb3JlLgo+Cj4gTm90ZSB0aGF0IGEgS1Vu
aXQgY2xlYW51cCBhY3Rpb24gcmVnaXN0ZXJlZCByaWdodCBhZnRlcgo+IGNsa19yYXRlX2V4Y2x1
c2l2ZV9nZXQoY2xrKSB3b3VsZCBzdGlsbCBydW4gYWZ0ZXIgcGFyZW50LWNsayBpcyB1bnJlZ2lz
dGVyZWQKPiBkdWUgdG8gcmV2ZXJzZS1vcmRlciB0ZWFyZG93biwgc28gY2xrX3JhdGVfZXhjbHVz
aXZlX3B1dChjbGspIG5lZWRzIHRvIHJ1bgo+IGJlZm9yZSBwYXJlbnQtY2xrIGlzIHVucmVnaXN0
ZXJlZCBvbiBlcnJvciBwYXRocy4KPgo+IC0tIAo+IFNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBz
Oi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxOC1jbGstY2NmLXJhbmdlLWZpeHVwcy12
MS0wLTNjNTE1YTA0YTdmNEBiYXlsaWJyZS5jb20/cGFydD01Cj4KPiBfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IGxpbnV4LWFtbG9naWMgbWFpbGluZyBs
aXN0Cj4gbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCj4gaHR0cDovL2xpc3RzLmlu
ZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCgotLSAKSmVyb21lCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxv
Z2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
