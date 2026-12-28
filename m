Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1282606A31F
	for <linux-amlogic@archiver.kernel.org>; Mon, 28 Dec 2026 05:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iUajDNW4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXAJFMxm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6Hsi+SUqr62AnQsldEdkvACgg9AUdrUYcP/N+oJ4qNo=; b=iUajDNW4zx1oeQunTGQg80J1tV
	JxscL7emuYX0XDvXfRE4yAnmxb4cFuSQMZmcGf0/q0/kPwYxDt7wql+LUaktJFCwfttMceUIiIOTO
	Og0nLZMMgi4d7zCrBd79bfaf+SB3XIQskfvb38bJfoMJjT50DbcIyTbYQ2B4hNBQ08DeWtKgoYqnu
	ilQ1ZKm4tneDEuxBA2A7P+NxtAoAN3DlEKAddxJvTGfFdKvCJo+aqRqHeiauK0WiUot1F4tKAn7Mh
	IpDh5TuaOfT9wUn4Doj9TXIHSrKrWfMcaNcQO4+ZXH18KnTe7JhGpOeeQ5DKYW6/w3Hhprg8VtdQd
	ixDsTDrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3CK-00000001c8b-2f0O;
	Mon, 28 Dec 2026 05:23:04 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3CJ-00000001c89-260a;
	Mon, 28 Dec 2026 05:23:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A434460ABF;
	Mon, 28 Dec 2026 05:23:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC09A1F000D9;
	Mon, 28 Dec 2026 05:23:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798435382;
	bh=bhy71ANaT8kU02slDfZzqpDhc+qgkQo9OLwvag7w4U4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hXAJFMxmGD7RWa2NRVkudX529JtiEV7cBFsemqJKPRFb0sTbrmfSy1DbwSsziUAfa
	 hz0a71jaeVanwRv7ry81kuKC6URWqEWaad8nKcvuh1bR9afmsS0motc4UGcABVGDti
	 dnu+aNKRHSL17h6Dj/CvvOSuU5lT9aLqFbRq4No8Hd3LL7JIkNsAEdLsmxPM3LH67P
	 Ei09b3+PHUs2Dy4AyF8c64FOjb+Sd5PJQsAscVDyPoW1cqY5os1rc2ib3dh5fAL0wC
	 Zcwqvz4XeAeJilFWIEa0j512JH6JbrFglfm7SONqJIVFC8MaC3ibcH/tlTNC0Bzq5W
	 smwjdjyDWTHSg==
Message-ID: <sashiko-outbox-289995@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/6] arm64: dts: amlogic: g12a: add CVBS DAC PHY
 support
To: "Cheng Li" <cheng.li@amlogic.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261228-cvbs-community-v2-5-aae2a041b48b@amlogic.com>
References: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com>
 <20261228-cvbs-community-v2-5-aae2a041b48b@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:22:59 +0000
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSBhcm02NDogZHRzOiBhbWxv
Z2ljOiB2cHUgcGh5cyBicmVha3MgZGlzcGxheSB3aGVuIENWQlMgUEhZIGlzCiAgZGlzYWJsZWQK
LSBbTG93XSBhcm02NDogZHRzOiBhbWxvZ2ljOiB2aWRlby1kYWNAMmVjIGZhaWxzIG1lc29uLWd4
LWhoaS1zeXNjdHJsCiAgc2NoZW1hCi0tCgpjb21taXQgNjIzN2IwYzQ2MjY4M2NmYjA2NjNkOTc4
MjFlYTkyN2I0YzIwNTMyMQpBdXRob3I6IENoZW5nIExpIDxjaGVuZy5saUBhbWxvZ2ljLmNvbT4K
CmFybTY0OiBkdHM6IGFtbG9naWM6IGcxMmE6IGFkZCBDVkJTIERBQyBQSFkgc3VwcG9ydAoKVGhp
cyBjb21taXQgYWRkcyB0aGUgQ1ZCUyBEQUMgUEhZIG5vZGUgdW5kZXIgdGhlIEcxMiBISEkgc3lz
dGVtCmNvbnRyb2xsZXIgYW5kIHJlZmVyZW5jZXMgaXQgZnJvbSB0aGUgVlBVIG5vZGUuCgo+IGRp
ZmYgLS1naXQgYS9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvbWVzb24tZzEyLWNvbW1vbi5k
dHNpIGIvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL21lc29uLWcxMi1jb21tb24uZHRzaQo+
IGluZGV4IDQzNGRmMjVmNjI0N2UuLjgzZWJjZTE2ODgxNjkgMTAwNjQ0Cj4gLS0tIGEvYXJjaC9h
cm02NC9ib290L2R0cy9hbWxvZ2ljL21lc29uLWcxMi1jb21tb24uZHRzaQo+ICsrKyBiL2FyY2gv
YXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9tZXNvbi1nMTItY29tbW9uLmR0c2kKPiBAQCAtMTYyMyw2
ICsxNjIzLDggQEAgaGhpOiBzeXN0ZW0tY29udHJvbGxlckAwIHsKPiAgCQkJCQljb21wYXRpYmxl
ID0gImFtbG9naWMsbWVzb24tZ3gtaGhpLXN5c2N0cmwiLAo+ICAJCQkJCQkgICAgICJzaW1wbGUt
bWZkIiwgInN5c2NvbiI7Cj4gIAkJCQkJcmVnID0gPDAgMCAwIDB4NDAwPjsKPiArCQkJCQkjYWRk
cmVzcy1jZWxscyA9IDwxPjsKPiArCQkJCQkjc2l6ZS1jZWxscyA9IDwxPjsKPiAgCj4gIAkJCQkJ
Y2xrYzogY2xvY2stY29udHJvbGxlciB7Cj4gIAkJCQkJCWNvbXBhdGlibGUgPSAiYW1sb2dpYyxn
MTJhLWNsa2MiOwo+IEBAIC0xNjgzLDYgKzE2ODUsMTMgQEAgbWlwaV9hbmFsb2dfZHBoeTogcGh5
IHsKPiAgCQkJCQkJI3BoeS1jZWxscyA9IDwwPjsKPiAgCQkJCQkJc3RhdHVzID0gImRpc2FibGVk
IjsKPiAgCQkJCQl9Owo+ICsKPiArCQkJCQljdmJzX2RhYzogdmlkZW8tZGFjQDJlYyB7Cj4gKwkJ
CQkJCWNvbXBhdGlibGUgPSAiYW1sb2dpYyxtZXNvbi1nMTJhLWN2YnMtZGFjIiwKPiArCQkJCQkJ
CSAgICAgImFtbG9naWMsbWVzb24tY3Zicy1kYWMiOwo+ICsJCQkJCQlyZWcgPSA8MHgyZWMgMHg4
PjsKPiArCQkJCQkJI3BoeS1jZWxscyA9IDwwPjsKPiArCQkJCQl9Owo+ICAJCQkJfTsKPiAgCQkJ
fTsKCltTZXZlcml0eTogTG93XQpEb2VzIGFkZGluZyB2aWRlby1kYWNAMmVjIGhlcmUgZmFpbCBk
dGJzX2NoZWNrIGFnYWluc3QgdGhlIEhISSBzeXNjb24KYmluZGluZz8KCmFtbG9naWMsbWVzb24t
Z3gtaGhpLXN5c2N0cmwueWFtbCBkZWZpbmVzIHZpZGVvLWRhYyBhcyBhIGxpdGVyYWwga2V5CnVu
ZGVyIHByb3BlcnRpZXMgd2l0aCBhZGRpdGlvbmFsUHJvcGVydGllczogZmFsc2UsIGluc3RlYWQg
b2YgbWF0Y2hpbmcKXnZpZGVvLWRhY0BbMC05YS1mXSskIHVuZGVyIHBhdHRlcm5Qcm9wZXJ0aWVz
LgoKU2luY2UgYW1sb2dpYyxtZXNvbi1jdmJzLWRhYy55YW1sIHJlcXVpcmVzIHRoZSB1bml0IGFk
ZHJlc3MsIGR0YnNfY2hlY2sKcmVqZWN0cyB2aWRlby1kYWNAMmVjIG9uIGFsbCBHMTJBLCBHMTJC
LCBhbmQgU00xIERUQnMuCgo+IEBAIC0yMTc2LDYgKzIxODUsOCBAQCB2cHU6IHZwdUBmZjkwMDAw
MCB7Cj4gIAkJCSNhZGRyZXNzLWNlbGxzID0gPDE+Owo+ICAJCQkjc2l6ZS1jZWxscyA9IDwwPjsK
PiAgCQkJYW1sb2dpYyxjYW52YXMgPSA8JmNhbnZhcz47Cj4gKwkJCXBoeXMgPSA8JmN2YnNfZGFj
PjsKPiArCQkJcGh5LW5hbWVzID0gImN2YnMtZGFjIjsKPiAgCj4gIAkJCS8qIENWQlMgVkRBQyBv
dXRwdXQgcG9ydCAqLwo+ICAJCQljdmJzX3ZkYWNfcG9ydDogcG9ydEAwIHsKCltTZXZlcml0eTog
SGlnaF0KQ2FuIGFkZGluZyBwaHlzID0gPCZjdmJzX2RhYz4gdW5jb25kaXRpb25hbGx5IHRvIHZw
dSBicmVhayBhbGwgZGlzcGxheQpvdXRwdXRzIHdoZW4gQ09ORklHX1BIWV9NRVNPTl9DVkJTX0RB
QyBpcyBkaXNhYmxlZD8KCkNPTkZJR19EUk1fTUVTT04gdXNlcyBpbXBseSBQSFlfTUVTT05fQ1ZC
U19EQUMgcmF0aGVyIHRoYW4gc2VsZWN0LCBzbwpidWlsZHMgd2l0aCBDT05GSUdfR0VORVJJQ19Q
SFk9eSBhbmQgQ09ORklHX1BIWV9NRVNPTl9DVkJTX0RBQz1uIGFyZQp2YWxpZCAoYW5kIG9sZGVy
IGtlcm5lbHMgYm9vdGluZyB0aGlzIERUQiBhbHNvIGxhY2sgdGhlIFBIWSBkcml2ZXIpLgoKT24g
Ym9hcmRzIHdpdGggYSBjb25uZWN0ZWQgY3Zic192ZGFjX3BvcnQsIG1lc29uX2Rydl9iaW5kX21h
c3RlcigpIGZpcnN0CnRlYXJzIGRvd24gc2ltcGxlZmIgdmlhIGFwZXJ0dXJlX3JlbW92ZV9hbGxf
Y29uZmxpY3RpbmdfZGV2aWNlcygpIGFuZAp0aGVuIGNhbGxzIG1lc29uX2VuY29kZXJfY3Zic19w
cm9iZSgpIC0+IG1lc29uX2VuY29kZXJfY3Zic19nZXRfcGh5KCkgLT4KZGV2bV9waHlfb3B0aW9u
YWxfZ2V0KCkuCgpCZWNhdXNlIHBoeXMgaXMgcHJlc2VudCBpbiBEVCB3aXRob3V0IGEgcHJvdmlk
ZXIsIF9vZl9waHlfZ2V0X3dpdGhfYXJncygpCnBlcm1hbmVudGx5IHJldHVybnMgLUVQUk9CRV9E
RUZFUiBpbnN0ZWFkIG9mIC1FTk9ERVYsIHNvCmRldm1fcGh5X29wdGlvbmFsX2dldCgpIHByb3Bh
Z2F0ZXMgdGhlIGVycm9yLiAgbWVzb25fZHJ2X2JpbmRfbWFzdGVyKCkKdGhlbiBhYm9ydHMgYmVm
b3JlIEhETUkgYW5kIERTSSBwcm9iZSwgbGVhdmluZyBubyBkaXNwbGF5IG9yIHNpbXBsZWZiLgoK
SW4gYWRkaXRpb24sIHBhcnNlX3BoeXMgaW4gZHJpdmVycy9vZi9wcm9wZXJ0eS5jIGNyZWF0ZXMg
YSBtYW5kYXRvcnkKZndfZGV2bGluayBzdXBwbGllciBsaW5rIGZyb20gdmlkZW8tZGFjQDJlYyB0
byB2cHUsIHN0YWxsaW5nIFZQVSBwcm9iZQp1bnRpbCBkZWZlcnJlZF9wcm9iZV90aW1lb3V0IGV4
cGlyZXMgKG9yIGluZGVmaW5pdGVseSB3aXRoCmRlZmVycmVkX3Byb2JlX3RpbWVvdXQ9LTEpIGV2
ZW4gb24gSERNSS1vbmx5IGFuZCBEU0ktb25seSBib2FyZHMuCgotLSAKU2FzaGlrbyBBSSByZXZp
ZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjI4LWN2YnMtY29tbXVu
aXR5LXYyLTAtYWFlMmEwNDFiNDhiQGFtbG9naWMuY29tP3BhcnQ9NQoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxp
c3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRl
YWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
