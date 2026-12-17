Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5028E606A32E
	for <linux-amlogic@archiver.kernel.org>; Thu, 17 Dec 2026 09:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T6wRfvkL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FjaQLi6a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uOhSJulNGcHD3iDrI5qEMRAamkjBN4z6XxFl2ec3daQ=; b=T6wRfvkLDvqGddfj+v/xx88j/E
	iRJTA+ZDkIBV0BkFfxRnZNm/zqBREuMvxeYS2WPCcseI7FRoJzlx8y4k+TFWM9lgOWE9iL1EH+6oG
	7RDW62FAtN1V3IDu0TUWM9R9R4Ox85AjZYFik5H+kPtWHMlGGswQLkBB3In3cuRsEjMXWFEk+zcQN
	55DCn9xJFYaeyGongkApN0xd2vuaPBrSVj95fN+l7tImzYSjM7X74GhO4e0LMWYDpY8o13uWDF1Nc
	R93fSGS/PFQGbWu7Wu5T026Yt1ejXfm/eG+NfOzfvEz568Ftpx1Nbpw28CxwcseexbuOj+KRWyO/o
	c66+iJLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7a0-0000000GB50-0qnR;
	Thu, 17 Dec 2026 09:15:16 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7Zy-0000000GB4k-1kA0
	for linux-amlogic@lists.infradead.org;
	Thu, 17 Dec 2026 09:15:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D2C5E4503B;
	Thu, 17 Dec 2026 09:15:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8624C1F00936;
	Thu, 17 Dec 2026 09:15:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797498912;
	bh=+41JbDtPc+jF5VhGCIGZ3XJdrxGRcFgRSKYYov0m3qU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FjaQLi6aTpbPPVuCAxCCpU8OEgss4PjOKm/o9fYNVrsKo/aiP95vgb7rKJpTAyMks
	 pubh4wLhwHDCWajznk5MLICKtJtWXqAo5mxz2ANNAelxBn+W6he4SKaj2cabrmr7eP
	 0cAz5GsamrscdQMz0+q6GHXFr4LDy7rBOW0TamJBGFeTFk/gW8vTvSIHWU+FFb4qhN
	 f6mDGXrOVKOifZIyb1Yq0qwwaf4tT/Zxm/tseI8xUX5Kjn8dSbcSMNz264xZH+Du/g
	 MzVuAvI0pa8LAlFOeSMcsRKO2V8b7U7dA0nlCwxRdjFkPw2cS6w8VqCHvXPUHiGU1A
	 QwRsokJhHpoZQ==
Message-ID: <sashiko-outbox-274873@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] mmc: meson-mx-sdhc: Move IRQ handling to threaded
 handler
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: linux-amlogic@lists.infradead.org, linux-rt-devel@lists.linux.dev, neil.armstrong@linaro.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261217090319.409380-1-shanshanzhang711@gmail.com>
References: <20261217090319.409380-1-shanshanzhang711@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 09:15:12 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbW1jOiBtZXNvbi1teC1z
ZGhjOiBzdGFsZSBob3N0LT5jbWQgbG9hZCBpbgogIG1lc29uX214X3NkaGNfaXJxKCkKLS0KCmNv
bW1pdCA2MjZlNjhhYmI5ZDE3MWY2NGM3NmFjMmYyZjRkODIxYmY5M2FjNDU3CkF1dGhvcjogU2hh
blNoYW5aaGFuZyA8c2hhbnNoYW56aGFuZzcxMUBnbWFpbC5jb20+CgptbWM6IG1lc29uLW14LXNk
aGM6IE1vdmUgSVJRIGhhbmRsaW5nIHRvIHRocmVhZGVkIGhhbmRsZXIKClRoaXMgY29tbWl0IG1l
cmdlcyBtZXNvbl9teF9zZGhjX2lycSgpIGFuZCBtZXNvbl9teF9zZGhjX2lycV90aHJlYWQoKSBp
bnRvCmEgc2luZ2xlIHRocmVhZGVkIElSUSBoYW5kbGVyIHNvIHJlZ21hcCByZWFkcyBubyBsb25n
ZXIgcnVuIGluIGhhcmQgSVJRCmNvbnRleHQgb24gUFJFRU1QVF9SVC4KCj4gZGlmZiAtLWdpdCBh
L2RyaXZlcnMvbW1jL2hvc3QvbWVzb24tbXgtc2RoYy1tbWMuYyBiL2RyaXZlcnMvbW1jL2hvc3Qv
bWVzb24tbXgtc2RoYy1tbWMuYwo+IGluZGV4IGZiNDllYTcxMjg5ZTYuLjQyNGI4ZTUxY2E2YzQg
MTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9tbWMvaG9zdC9tZXNvbi1teC1zZGhjLW1tYy5jCj4gKysr
IGIvZHJpdmVycy9tbWMvaG9zdC9tZXNvbi1teC1zZGhjLW1tYy5jCj4gQEAgLTUzOCw3ICs1Mzgs
NyBAQCBzdGF0aWMgaXJxcmV0dXJuX3QgbWVzb25fbXhfc2RoY19pcnEoaW50IGlycSwgdm9pZCAq
ZGF0YSkKPiAgewo+ICAJc3RydWN0IG1lc29uX214X3NkaGNfaG9zdCAqaG9zdCA9IGRhdGE7Cj4g
IAlzdHJ1Y3QgbW1jX2NvbW1hbmQgKmNtZCA9IGhvc3QtPmNtZDsKPiAtCXUzMiBpY3RsLCBpc3Rh
Owo+ICsJdTMyIGljdGwsIGlzdGEsIHZhbDsKPiAgCj4gIAlyZWdtYXBfcmVhZChob3N0LT5yZWdt
YXAsIE1FU09OX1NESENfSUNUTCwgJmljdGwpOwo+ICAJcmVnbWFwX3JlYWQoaG9zdC0+cmVnbWFw
LCBNRVNPTl9TREhDX0lTVEEsICZpc3RhKTsKPiBAQCAtNTQ2LDYgKzU0Niw5IEBAIHN0YXRpYyBp
cnFyZXR1cm5fdCBtZXNvbl9teF9zZGhjX2lycShpbnQgaXJxLCB2b2lkICpkYXRhKQo+ICAJaWYg
KCEoaWN0bCAmIGlzdGEpKQo+ICAJCXJldHVybiBJUlFfTk9ORTsKPiAgCj4gKwlpZiAoV0FSTl9P
TighY21kKSkKPiArCQlyZXR1cm4gSVJRX0hBTkRMRUQ7Cj4gKwoKW1NldmVyaXR5OiBNZWRpdW1d
CkNhbiBtZXNvbl9teF9zZGhjX2lycSgpIG9ic2VydmUgYSBzdGFsZSBOVUxMIGhvc3QtPmNtZCBo
ZXJlIG5vdyB0aGF0IGl0CnJ1bnMgaW4gdGhyZWFkZWQgY29udGV4dD8KCkJlY2F1c2UgbWVzb25f
bXhfc2RoY19pcnEoKSBpcyBub3cgcHJlZW1wdGlibGUgYW5kIHJlZ21hcF9yZWFkKCkgYWNxdWly
ZXMKYSBzbGVlcGluZyBzcGlubG9ja190IG9uIFBSRUVNUFRfUlQsIHRoZSB0aHJlYWQgY2FuIGJl
IHByZWVtcHRlZCBvciBibG9jawpiZXR3ZWVuIGxvYWRpbmcgaG9zdC0+Y21kIGF0IGZ1bmN0aW9u
IGVudHJ5IGFuZCByZWFkaW5nIE1FU09OX1NESENfSUNUTAphbmQgTUVTT05fU0RIQ19JU1RBLiAg
SWYgYSBzcHVyaW91cyBpbnRlcnJ1cHQgd2FrZXMgdGhlIHRocmVhZCB3aGlsZQpob3N0LT5jbWQg
aXMgTlVMTCBhbmQgYW5vdGhlciBDUFUgc3VibWl0cyBhIGNvbW1hbmQgaW4gdGhhdCB3aW5kb3c6
CgpDUFUwIChpcnEgdGhyZWFkKSAgICAgICAgICAgICAgIENQVTEKbWVzb25fbXhfc2RoY19pcnEo
KQogIGNtZCA9IGhvc3QtPmNtZDsgLyogTlVMTCAqLwogIC8qIHByZWVtcHRlZCAvIHJlZ21hcCBs
b2NrICovCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgbWVzb25fbXhfc2RoY19zdGFy
dF9jbWQoKQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgaG9zdC0+Y21kID0gY21k
OwogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgcmVnbWFwX3dyaXRlKC4uLiwgTUVT
T05fU0RIQ19JQ1RMLCAuLi4pOwogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgcmVn
bWFwX3dyaXRlKC4uLiwgTUVTT05fU0RIQ19TRU5ELCAuLi4pOwogICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgLyogaGFyZHdhcmUgcmFpc2VzIElTVEEgKi8KICByZWdtYXBfcmVhZCgu
Li4sIElDVEwsICZpY3RsKTsKICByZWdtYXBfcmVhZCguLi4sIElTVEEsICZpc3RhKTsKICAvKiBp
Y3RsICYgaXN0YSAhPSAwICovCiAgaWYgKFdBUk5fT04oIWNtZCkpICAgICAgICAgICAgPC0tIHN0
YWxlIE5VTEwsIHJldHVybnMgSVJRX0hBTkRMRUQKClRoaXMgdHJpZ2dlcnMgYSBzcHVyaW91cyBX
QVJOX09OIGFuZCByZXR1cm5zIElSUV9IQU5ETEVEIHdpdGhvdXQKY29tcGxldGluZyB0aGUgcmVx
dWVzdCB2aWEgbWVzb25fbXhfc2RoY19yZXF1ZXN0X2RvbmUoKSBvciBjbGVhcmluZyB0aGUKaW50
ZXJydXB0IHN0YXR1cywgaGFuZ2luZyB0aGUgYWN0aXZlIE1NQyByZXF1ZXN0LgoKTG9hZGluZyBo
b3N0LT5jbWQgYWZ0ZXIgdGhlICJpZiAoIShpY3RsICYgaXN0YSkpIiBjaGVjayBhdm9pZHMgdGhl
IHN0YWxlCk5VTEwgYW5kIG9yZGVycyB0aGUgbG9hZCBhZnRlciB0aGUgcmVnbWFwIGxvY2sgaGFu
ZG9mZiB3aXRoCm1lc29uX214X3NkaGNfc3RhcnRfY21kKCkuCgotLSAKU2FzaGlrbyBBSSByZXZp
ZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjE3MDkwMzE5LjQwOTM4
MC0xLXNoYW5zaGFuemhhbmc3MTFAZ21haWwuY29tP3BhcnQ9MQoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QK
bGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
