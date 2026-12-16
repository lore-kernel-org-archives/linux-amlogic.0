Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70464606A321
	for <linux-amlogic@archiver.kernel.org>; Wed, 16 Dec 2026 18:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kbiID12T;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=AkF2YM7Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oKiuBwu9uNTFJc5Kob7LtNnxTbKKZ+q5HK2LJfojRWk=; b=kbiID12TPTA0Hpkb7bbbkH1Bz2
	Mlw3D3k86++ueQ+pRqCfDqpLsLIo1IFovV/KLsOmtGPvJcWVFn5VAlLOGYvDAzeAMZg4/nUS+Boxw
	jwmBOZ/UTvsckdGiEYvflMmTh65SfAPhDVDtB67huQHfRPJHnxe5IvQuH4PoScgF6ukMGjoX9+jb7
	1EstxN+i/6l4DlOR97K5jiQJIdkwRt1h1JevVZKwFX2lEAA9xEmuTbgj6dq29nbsPV7ZuGXD//cSM
	hXB25Yo+mRXczPmIHiUMT5RhHiHjMcZwtLH51NHDztytFA7bOXos38gGuQ4joehUhLKneN3/L2y22
	WBrWztcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdu1R-0000000Eno7-0JuO;
	Wed, 16 Dec 2026 18:46:41 +0000
Received: from sender-op-o17.zoho.eu ([136.143.169.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdu1O-0000000Enmw-0g2g;
	Wed, 16 Dec 2026 18:46:39 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797446792; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=ebsubwpyPZ2qq2vYEd5ynQ9UYFJ3fzglr2Vzilg+p5herooAdkwLnMdroIQTOxnWgOl/hu1BpS7XWN2WP6Nf0BAcg6tFeax+82Kv2+sIBDwnSDBq/h6w0zsblnYpI1nc/pEtpi/ckP0BW8+YIaO4yRI7oB2p4aKFa4KatzC1mcc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797446792; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Y0A3cWSRI1oJccA+vJG17dhpzn2EjhwrjVncYONKf38=; 
	b=Hork3ZgWsL8afD5XPnDnp2MGwK7N1L1iE/5faxqy6eRO4MBve3L1Gs8ymMP2WvYfIhQKcnbqWbGnWpTQffFUvqtTCslIQHk3PTxYfy7wenjW8d/pW37u5y1cW3MsjEY515bF1+qQfTlALqrOCCMRXVf1LC9zyVIP7/aj9A3VCsw=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=AkF2YM7QRYIrYqUW7fcgHCjUsxhkmsjWkBs114Gf0w1sYGcjjTYuDaHXV3ABexiMrE9Xa1scLHU25ygHSidUlDu/7lP3kY6oE7dhmK7OdZHwXZXuWa1nSLKaQXN9ME4Y/rYgIoVjLObdcwLH6dq9k+/xNqTQT5niQJCzB3c1aTA=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=Y0A3cWSRI1oJccA+vJG17dhpzn2EjhwrjVncYONKf38=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797446789551389.1185353415219;
	Wed, 16 Dec 2026 19:46:29 +0100 (CET)
Date: Wed, 16 Dec 2026 20:46:28 +0200
From: Igor Velkov <iav@iav.lv>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Igor Velkov <iav@iav.lv>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-pwm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pwm: meson: Restore the registers after hibernation
Message-ID: <20261216-203059-re-aa4a52b4@iav.lv>
In-Reply-To: <ayJj0bqIUUdLMPA7@monoceros>
References: <20261120-pwm-meson-hib-v1-1-606e947b2c1f@iav.lv> <ayEqawwE_zKpjMEK@monoceros> <20261215-192809-re-730f2d8b@iav.lv> <ayJj0bqIUUdLMPA7@monoceros>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_104638_475547_7092C889 
X-CRM114-Status: GOOD (  11.80  )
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMTYsIDIwMjYgYXQgMTE6MTMgKzAxMDAsIFV3ZSBLbGVpbmUtS8O2bmlnIHdy
b3RlOgo+IE9uIFR1ZSwgRGVjIDE1LCAyMDI2IGF0IDA3OjMxOjU3UE0gKzAyMDAsIElnb3IgVmVs
a292IHdyb3RlOgo+ID4gQWZ0ZXIgdGhlIHJlc3RvcmUgUkVHX01JU0NfQUIgcmVhZHMgMHgwMDAw
MDAwMgo+ID4gKFBXTV9CX0VOIG9ubHkpOyB3cml0aW5nIDB4MDA4MDAwYzIgYmFjayBzdGFydHMg
dGhlIGZhbi4KPgo+IFNvIHRoZSBtaW5pbWFsIGZpeCB3b3VsZCBiZSB0byBqdXN0IHJlc3RvcmUg
UkVHX01JU0NfQUIgYW5kIHJlbHkgb24gdGhlCj4gY29uc3VtZXIgdG8gcmVhcHBseSB0aGUgZGVz
aXJlZCBjb25maWd1cmF0aW9uIG9uIHJlc3VtZSwgcmlnaHQ/CgpGb3IgcHdtLWZhbiwgeWVzOiBv
bmNlIHB3bS1mYW4gaGFkIHJld3JpdHRlbiB0aGUgZHV0eSBjeWNsZSBhbmQKUFdNX0JfRU4sIHdy
aXRpbmcgUkVHX01JU0NfQUIgYWxvbmUgd2FzIGVub3VnaC4KCkEgY29ycmVjdGlvbiB0byBteSBs
YXN0IG1haWw6IDB4MDAwMDAwMDIgd2FzIHJlYWQgYWZ0ZXIgdGhlIGZhbiBzcGVlZAp3YXMgc2V0
IGFnYWluIHRocm91Z2ggaHdtb247IHJpZ2h0IGFmdGVyIHRoZSByZXN0b3JlIFJFR19NSVNDX0FC
IHJlYWQKMHgwMDAwMDAwMCwgd2l0aCBwd20tZmFuIGRpc2FibGVkLgoKPgo+ID4gVGhlIG90aGVy
IGNvbnN1bWVyIG9uIHRoaXMgYm9hcmQgaXMgcHdtLXJlZ3VsYXRvciBmb3IgVkREQ1BVIG9uCj4g
PiBwd21fQU9fY2Q7IGl0IGhhcyBubyBzdXNwZW5kL3Jlc3VtZSBjYWxsYmFja3MuCj4KPiBBbmQg
aXMgcHdtX0FPX2NkIGRpc2FibGVkIG9uIHN1c3BlbmQgKGJlY2F1c2UgdGhlIGNvbnN1bWVyIG9m
IHRoZQo+IHJlZ3VsYXRvciBkb2VzIHRoYXQgaW4gaXRzIHN1c3BlbmQgY2FsbGJhY2spPwoKTm8u
IFZERENQVSBoYXMgcmVndWxhdG9yLWFsd2F5cy1vbiBhbmQgbm8gcmVndWxhdG9yLXN0YXRlLW1l
bSwKcHdtLXJlZ3VsYXRvciBoYXMgbm8gUE0gY2FsbGJhY2tzLCBhbmQgdGhlIFNNMSBEVCBoYXMg
bm8gb3BwLXN1c3BlbmQKZm9yIGNwdWZyZXEtZHQuIFNvIHRoZSBrZXJuZWwgbGVhdmVzIHRoZSBj
aGFubmVsIGVuYWJsZWQsIGFuZCB3aXRob3V0CnRoZSBwYXRjaCBub3RoaW5nIHJld3JpdGVzIGl0
cyBSRUdfUFdNX0Igb24gcmVzdW1lOiBpdCBrZWVwcyB3aGF0ZXZlcgp3YXMgcHJvZ3JhbW1lZCBi
ZWZvcmUgdGhlIGltYWdlIHdhcyBsb2FkZWQgdW50aWwgY3B1ZnJlcSBuZXh0IGNoYW5nZXMKdGhl
IHZvbHRhZ2UuCgpJZ29yCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmlu
ZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9s
aW51eC1hbWxvZ2ljCg==
