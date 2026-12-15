Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C035E606A31D
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 22:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MVFPRDD5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VgKHkHQ+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZtosKBxqwFpCwK+npMyP+2q1kbwoJppocXONLQVZ9zU=; b=MVFPRDD5WqI9L6IS24f9hYpVzf
	OTK6nPzkwyuDle4T2DHWRXEx+MTrLAlrrreyo92IYsk8NrJN7YQeJMDrBTYZk5dQAn+DbT4b04+r/
	V1QiaYOqGfmDzZ5A8cA3A0N0DIAqVrgPJThcdsJ9q7mELqn37p8d81cy9gehczi8xSg1J2ofaNPGz
	igrG9aHDvIEsda7umJwZR7VaX1Whnd7RkAhJzAC9Vhqdx6jm8HJU6FjUMyrM3wpsmw5Pa5C0lofBZ
	6oGlADQOILXeaG7ai76SZ32XUUahcqeGXKo1J/3HdOSdugULEvO7HjnQPo653fL9W4ZhLxP7iiiY8
	Tm7XHnYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbN6-0000000BliM-1UIy;
	Tue, 15 Dec 2026 22:51:48 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbN5-0000000BliG-2CwK
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 22:51:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C65B4448B7;
	Tue, 15 Dec 2026 22:51:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DC211F00936;
	Tue, 15 Dec 2026 22:51:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375106;
	bh=gB5LHrlt1ZcLqQnJrzXnht0MYrYeiJT30bqR2xwHkes=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VgKHkHQ+9MZzOwtyp6FAd69UEbbWy9fXonLU0Y7P4fHK++VH+uUb+1SqwFeocc2kJ
	 farHGnA3/6gggKutwPdaxY62hkYJHNUoNq/4fSBStefkG5dbxUk5hwUGJV8xjb6Zu0
	 nx5bVaSP1TGXUCyOT4AOoNjrJyIqqREEG4ZTD/XAUiyfBvyPtbiaCsDfdGSwTDsRlQ
	 feCdoWgoEKdehzjyFs8uPM9Vq5TO+P/jrFg/CrrNy0lyKR5tuiSD9ekoNZ/Aj3/27P
	 U8cRrhAbmqO9rSCJSZwv/FQ3zSMxpc2DWUl8JA+s92TBMT1mcvkVWVKlb4WtrVTm/V
	 M4w5wmXn3eQUg==
Message-ID: <sashiko-outbox-271549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] mmc: meson-gx: tune the CMD delay for HS400 on the
 T7
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261215224031.292008-4-tanure@linux.com>
References: <20261215224031.292008-1-tanure@linux.com>
 <20261215224031.292008-4-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 22:51:45 +0000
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
IG1lc29uX21tY19oczQwMF9jbWRfdGVzdCgpIGlnbm9yZXMgUjEgY2FyZAogIHN0YXR1cyBlcnJv
cnMKLSBbTWVkaXVtXSBtbWM6IG1lc29uLWd4OiBtZXNvbl9tbWNfaHM0MDBfd2FsaygpIGxlYXZl
cyBtYXggZGVsYXkKICBwcm9ncmFtbWVkIG9uIGVycm9yCi0tCgpjb21taXQgZWExOTFmZWZjZmRi
N2ExMDZmZDE5ZGZjOGE1OTNhNjlmMGI4MTk0MApBdXRob3I6IEx1Y2FzIFRhbnVyZSA8dGFudXJl
QGxpbnV4LmNvbT4KCm1tYzogbWVzb24tZ3g6IHR1bmUgdGhlIENNRCBkZWxheSBmb3IgSFM0MDAg
b24gdGhlIFQ3CgpUaGlzIGNvbW1pdCBhZGRzIEhTNDAwIENNRCBpbnB1dCBkZWxheSB0dW5pbmcg
YmVmb3JlIGRhdGEgc3Ryb2JlIHR1bmluZwpieSBleHRyYWN0aW5nIGEgc2hhcmVkIGRlbGF5LXN3
ZWVwIGhlbHBlciBhbmQgcHJvYmluZyBDTUQxMyBhY3Jvc3MKREVMQVkyX0NNRF9NQVNLLgoKPiBk
aWZmIC0tZ2l0IGEvZHJpdmVycy9tbWMvaG9zdC9tZXNvbi1neC1tbWMuYyBiL2RyaXZlcnMvbW1j
L2hvc3QvbWVzb24tZ3gtbW1jLmMKPiBpbmRleCA5YzVhY2U4NDc1ODYyLi5hMDY1NWUwNGUwMjhl
IDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvbW1jL2hvc3QvbWVzb24tZ3gtbW1jLmMKPiArKysgYi9k
cml2ZXJzL21tYy9ob3N0L21lc29uLWd4LW1tYy5jCgpbIC4uLiBdCgo+IEBAIC02MjEsMjUgKzYy
NSw1MyBAQCBzdGF0aWMgdm9pZCBtZXNvbl9tbWNfc2V0X2hzNDAwKHN0cnVjdCBtZXNvbl9ob3N0
ICpob3N0LCBib29sIGVuYWJsZSkKPiAgCWhvc3QtPmhzNDAwID0gZW5hYmxlOwo+ICB9Cj4gIAo+
IC1zdGF0aWMgaW50IG1lc29uX21tY19leGVjdXRlX2hzNDAwX3R1bmluZyhzdHJ1Y3QgbW1jX2hv
c3QgKm1tYywKPiAtCQkJCQkgIHN0cnVjdCBtbWNfY2FyZCAqY2FyZCkKPiArc3RhdGljIGludCBt
ZXNvbl9tbWNfaHM0MDBfY21kX3Rlc3Qoc3RydWN0IG1tY19jYXJkICpjYXJkKQo+ICt7Cj4gKwlz
dHJ1Y3QgbW1jX2NvbW1hbmQgY21kID0gewo+ICsJCS5vcGNvZGUgPSBNTUNfU0VORF9TVEFUVVMs
Cj4gKwkJLmFyZyA9IGNhcmQtPnJjYSA8PCAxNiwKPiArCQkuZmxhZ3MgPSBNTUNfUlNQX1IxIHwg
TU1DX0NNRF9BQywKPiArCX07Cj4gKwlpbnQgaSwgZXJyOwo+ICsKPiArCWZvciAoaSA9IDA7IGkg
PCAxNjsgaSsrKSB7Cj4gKwkJZXJyID0gbW1jX3dhaXRfZm9yX2NtZChjYXJkLT5ob3N0LCAmY21k
LCAwKTsKPiArCQlpZiAoZXJyKQo+ICsJCQlyZXR1cm4gZXJyOwo+ICsJfQo+ICsKPiArCXJldHVy
biAwOwo+ICt9CgpbU2V2ZXJpdHk6IE1lZGl1bV0KU2hvdWxkIG1lc29uX21tY19oczQwMF9jbWRf
dGVzdCgpIGNoZWNrIGNtZC5yZXNwWzBdIGZvciBSMSBzdGF0dXMgZXJyb3JzCmluc3RlYWQgb2Yg
ZGlzY2FyZGluZyB0aGUgcmVzcG9uc2U/CgpJbiBtbWNfc2VsZWN0X2hzNDAwKCksIHRoZSBIUzQw
MCBzd2l0Y2ggdXNlcyBzZW5kX3N0YXR1cz1mYWxzZSBhbmQKbWVzb25fbW1jX29wcyBpbXBsZW1l
bnRzIC5jYXJkX2J1c3ksIHNvIFIxX1NXSVRDSF9FUlJPUiBpcyBjaGVja2VkIG9ubHkKaW4gbW1j
X3N3aXRjaF9zdGF0dXMoKSBhZnRlciB0dW5pbmcuICBTaW5jZSBSMV9TV0lUQ0hfRVJST1IgaXMK
Y2xlYXItb24tcmVhZCwgQ01EMTMgaGVyZSBjbGVhcnMgYW55IGxhdGNoZWQgc3dpdGNoIGVycm9y
IGJlZm9yZSB0aGVuLgoKRGlzY2FyZGluZyBjbWQucmVzcFswXSBhbHNvIHRyZWF0cyBkZWxheSB0
YXBzIHdoZXJlIHRoZSBjYXJkIHJlcG9ydHMgYW4KUjEgZXJyb3IgYml0IHN1Y2ggYXMgUjFfQ09N
X0NSQ19FUlJPUiBvciBSMV9JTExFR0FMX0NPTU1BTkQgaW4gYQpDUkMtdmFsaWQgcmVzcG9uc2Ug
YXMgcGFzc2luZy4KClsgLi4uIF0KCj4gKwlmb3IgKGkgPSAwOyBpIDw9IG1hc2sgPj4gX19mZnMo
bWFzayk7IGkrKykgewo+ICsJCXZhbCA9IHJlYWRsKGhvc3QtPnJlZ3MgKyByZWcpICYgfm1hc2s7
Cj4gKwkJd3JpdGVsKHZhbCB8IGZpZWxkX3ByZXAobWFzaywgaSksIGhvc3QtPnJlZ3MgKyByZWcp
OwoKWyAuLi4gXQoKPiAgCWlmICghYmVzdF9sZW4pIHsKPiAtCQlkZXZfZXJyKGhvc3QtPmRldiwg
IkhTNDAwOiBubyBkYXRhIHN0cm9iZSBzaGlmdCBnaXZlcyBnb29kIHJlYWRzXG4iKTsKPiArCQlk
ZXZfZXJyKGhvc3QtPmRldiwgIkhTNDAwOiBubyAlcyBkZWxheSB3b3JrcywgbGFzdCBlcnJvciAl
ZFxuIiwKPiArCQkJbmFtZSwgZXJyKTsKPiAgCQlyZXR1cm4gLUVJTzsKPiAgCX0KClsgLi4uIF0K
Cj4gK3N0YXRpYyBpbnQgbWVzb25fbW1jX2V4ZWN1dGVfaHM0MDBfdHVuaW5nKHN0cnVjdCBtbWNf
aG9zdCAqbW1jLAo+ICsJCQkJCSAgc3RydWN0IG1tY19jYXJkICpjYXJkKQo+ICt7Cj4gKwlzdHJ1
Y3QgbWVzb25faG9zdCAqaG9zdCA9IG1tY19wcml2KG1tYyk7Cj4gKwlpbnQgcmV0Owo+ICsKPiAr
CXJldCA9IG1lc29uX21tY19oczQwMF93YWxrKGhvc3QsIGNhcmQsIFNEX0VNTUNfREVMQVkyLCBE
RUxBWTJfQ01EX01BU0ssCj4gKwkJCQkgICAiQ01EIiwgbWVzb25fbW1jX2hzNDAwX2NtZF90ZXN0
KTsKPiArCWlmIChyZXQpCj4gKwkJcmV0dXJuIHJldDsKPiArCj4gKwlyZXR1cm4gbWVzb25fbW1j
X2hzNDAwX3dhbGsoaG9zdCwgY2FyZCwgU0RfRU1NQ19JTlRGMywKPiArCQkJCSAgICBJTlRGM19E
U19TSFRfTV9NQVNLLCAic3Ryb2JlIiwKPiArCQkJCSAgICBtZXNvbl9tbWNfaHM0MDBfZGF0YV90
ZXN0KTsKPiArfQoKW1NldmVyaXR5OiBNZWRpdW1dCkRvZXMgdGhpcyBlcnJvciBwYXRoIGxlYXZl
IFNEX0VNTUNfREVMQVkyIG9yIFNEX0VNTUNfSU5URjMgcHJvZ3JhbW1lZCB0bwp0aGUgbWF4aW11
bSBmYWlsaW5nIHRhcCAoNjMpIHdoZW4gbm8gd29ya2luZyBkZWxheSB3aW5kb3cgaXMgZm91bmQ/
CgpPbiBtbWNfcmV0dW5lKCkgLT4gbW1jX2hzMjAwX3RvX2hzNDAwKCkgLT4gbW1jX3NlbGVjdF9o
czQwMCgpLCB0aGUgaG9zdAppcyBhbHJlYWR5IGluIEhTNDAwIHRpbWluZyB3aGVuIHR1bmluZyBm
YWlscyBhbmQgc3RheXMgdGhlcmUgb24gZXJyb3IuClN1YnNlcXVlbnQgcmVjb3ZlcnkgY29tbWFu
ZHMgbGlrZSBfbW1jX2ZsdXNoX2NhY2hlKCkgaW4KbW1jX2h3X3Jlc2V0X3JlY292ZXJ5KCkgdGhl
biBydW4gd2l0aCB0aGF0IGZhaWxpbmcgZGVsYXkgYWN0aXZlLgoKRXZlbiBtZXNvbl9tbWNfc2V0
X2hzNDAwKGhvc3QsIGZhbHNlKSBuZXZlciBjbGVhcnMgSU5URjNfRFNfU0hUX01fTUFTSywKYW5k
IGEgZmFpbGluZyBzdHJvYmUgd2FsayBpbiBtZXNvbl9tbWNfZXhlY3V0ZV9oczQwMF90dW5pbmco
KSBsZWF2ZXMKU0RfRU1NQ19ERUxBWTIgc2V0LiAgQ2xlYXJpbmcgdGhlIGRlbGF5IGZpZWxkcyBv
biBlcnJvciwgbGlrZQptZXNvbl9tbWNfcmVzYW1wbGluZ190dW5pbmcoKSBkb2VzLCBhdm9pZHMg
bGVhdmluZyBzdGFsZSB0YXBzIGFjdGl2ZS4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRw
czovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTUyMjQwMzEuMjkyMDA4LTEtdGFudXJl
QGxpbnV4LmNvbT9wYXJ0PTMKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMu
aW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2xpbnV4LWFtbG9naWMK
