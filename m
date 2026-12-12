Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 135E2606A32C
	for <linux-amlogic@archiver.kernel.org>; Sat, 12 Dec 2026 20:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=45ekfJTz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DC8ZSqEq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4Zpy0tv1KL9tydLMxzRjQPvFQKiIANiaJ120HDWMGTY=; b=45ekfJTzDfvtQiwA71AAkLbh7K
	kKYtecFZgm82EVilCJqHFe9Lg4QLmWUcK2vg6b35HUtbMR0grSs+trGD+21m5nVMq5kOZ7iE/UMHJ
	1SgjaCT6DEYkR0HMNU1xz1WzGuLmXhBK6II1IQ/vrQJnVxAzjK9aC5dgdfOrb5iejxWef70pk8pyM
	/bH9Kt5QHNUWC1JvnEBfa96ZvTn1GiSvZlTpl7OLtkrXRcHjVIrs/wA8L9Aj1wN72sjO9d9Wzz6Tv
	66znrNLIb4k3O5cy3opJ/53DpyOE4fBH6wufBGjQPDyMO3uivH5X5DIxxlqlAx+N6f/rsqx0vFKHX
	NE2ryOaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcU7b-00000003diR-3sMD;
	Sat, 12 Dec 2026 20:55:11 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcU7a-00000003diH-2mgD
	for linux-amlogic@lists.infradead.org;
	Sat, 12 Dec 2026 20:55:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CF37161413;
	Sat, 12 Dec 2026 20:55:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34DD41F01562;
	Sat, 12 Dec 2026 20:55:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797108909;
	bh=oVSBOKVzyKZde/LZjscplw1mijFmzXP5SSm52VetRJU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DC8ZSqEqZN1+HMG5dELHj8l5+VDv8iAt+hDJ2Dla4AAi027FwnpGFcycKlYxy9JFd
	 itWGkBj/Zl5rMKI85apJP9OXpVObtokCYQ9NYCXWhGH8KRede28NKmD5NXfXCiY5md
	 5kpg60ilsFtb3q68gYT8ips0MgGBfxxBPiNIfzR+Tmwo5u0vdst3OxBKEPlAkwxeuU
	 Tgb7hE4u1Ku0xprTTC49LVBjTaETGzYQxJrQXNnVBexqu8KbbfLHWYRNXaEOde4E/1
	 kkR0ygOQT4v7My1RJF2CP5B5ySrz4Oelo1rDPmeDo3uvczCKUhCZaX5XX9AmmzAPyl
	 M145e/Ob8syYw==
Message-ID: <sashiko-outbox-266003@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC/RFT v2 09/18] clk: meson: pll: add optional
 prepare_lock callback
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261212-aml_pll_clock-v2-9-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-9-e23b60e8a3d8@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 20:55:08 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGNsazogbWVzb246IHBs
bDogcHJlcGFyZV9sb2NrKCkgb21pdHRlZCBmcm9tCiAgbWVzb25fY2xrX3BsbF9lbmFibGUoKQot
IFtMb3ddIGNsazogbWVzb246IHBsbDogY29tbWl0IG1lc3NhZ2UgY29udHJhZGljdHMKICBfX21l
c29uX2Nsa19wbGxfc2V0X3JhdGUoKQotLQoKY29tbWl0IDhkODkzYTBkYzdjOTVhMDBlMWY2MzAz
OTE4Njk4ZjYzM2MxMTcxOGIKQXV0aG9yOiBSb25hbGQgQ2xhdmVhdSA8bGludXgta2VybmVsLWRl
dkBhbGllbC5mcj4KCmNsazogbWVzb246IHBsbDogYWRkIG9wdGlvbmFsIHByZXBhcmVfbG9jayBj
YWxsYmFjawoKVGhpcyBjb21taXQgYWRkcyBhbiBvcHRpb25hbCBwcmVwYXJlX2xvY2soKSBjYWxs
YmFjayB0byBzdHJ1Y3QKbWVzb25fY2xrX3BsbF9kYXRhIGFuZCBpbnZva2VzIGl0IGZyb20gX19t
ZXNvbl9jbGtfcGxsX3NldF9yYXRlKCkgYWZ0ZXIKcHJvZ3JhbW1pbmcgdGhlIG11bHRpcGxpZXIg
YW5kIGZyYWN0aW9uYWwgcGFyYW1ldGVycy4KCj4gQWRkIGFuIG9wdGlvbmFsIHByZXBhcmVfbG9j
aygpIGNhbGxiYWNrIHRvIHN0cnVjdCBtZXNvbl9jbGtfcGxsX2RhdGEsCj4gaW52b2tlZCBpbiBt
ZXNvbl9jbGtfcGxsX3NldF9yYXRlKCkgcmlnaHQgYWZ0ZXIgcHJvZ3JhbW1pbmcgbSwgbiBhbmQK
PiBmcmFjLCBhbmQgYmVmb3JlIGVuYWJsaW5nL2xvY2tpbmcgdGhlIFBMTC4KCltTZXZlcml0eTog
TG93XQpJcyB0aGlzIGRlc2NyaXB0aW9uIGFjY3VyYXRlPyAgTmVpdGhlciBzdHJ1Y3QgbWVzb25f
Y2xrX3BsbF9kYXRhIG5vcgpfX21lc29uX2Nsa19wbGxfc2V0X3JhdGUoKSBoYXMgYW4gbiBwYXJh
bWV0ZXIgKG9ubHkgbSwgZnJhYywgYW5kCmZyYWNfbW9kZSBhcmUgcHJvZ3JhbW1lZCksIGFuZCBw
cmVwYXJlX2xvY2soKSBpcyBjYWxsZWQgYmVmb3JlIHRoZQohZW5hYmxlZCBlYXJseSByZXR1cm4g
c28gaXQgYWxzbyBydW5zIHdoZW4gdGhlIFBMTCBzdGF5cyBzdG9wcGVkLgoKPiBkaWZmIC0tZ2l0
IGEvZHJpdmVycy9jbGsvbWVzb24vY2xrLXBsbC5jIGIvZHJpdmVycy9jbGsvbWVzb24vY2xrLXBs
bC5jCj4gaW5kZXggMjdiYWY5ZDIzZmVkNC4uNDI1YTYzMDI2YjdiNiAxMDA2NDQKPiAtLS0gYS9k
cml2ZXJzL2Nsay9tZXNvbi9jbGstcGxsLmMKPiArKysgYi9kcml2ZXJzL2Nsay9tZXNvbi9jbGst
cGxsLmMKPiBAQCAtNDk2LDYgKzQ5Niw5IEBAIHN0YXRpYyBpbnQgX19tZXNvbl9jbGtfcGxsX3Nl
dF9yYXRlKHN0cnVjdCBjbGtfaHcgKmh3LCB1bnNpZ25lZCBsb25nIHJhdGUsCj4gIAkJCW1lc29u
X3Bhcm1fd3JpdGUoY2xrLT5tYXAsICZwbGwtPmZyYWNfbW9kZSwgISFmcmFjKTsKPiAgCX0KPiAg
Cj4gKwlpZiAocGxsLT5wcmVwYXJlX2xvY2spCj4gKwkJcGxsLT5wcmVwYXJlX2xvY2soY2xrLCBt
LCBmcmFjKTsKPiArCj4gIAkvKiBJZiB0aGUgcGxsIGlzIHN0b3BwZWQsIGJhaWwgb3V0IG5vdyAq
Lwo+ICAJaWYgKCFlbmFibGVkKQo+ICAJCXJldHVybiAwOwoKW1NldmVyaXR5OiBNZWRpdW1dCkNh
biBtZXNvbl9jbGtfcGxsX2VuYWJsZSgpIGxvY2sgdGhlIFBMTCB3aXRob3V0IHByZXBhcmVfbG9j
aygpIGV2ZXIKcnVubmluZz8KCklmIG1lc29uX2Nsa19wbGxfaW5pdCgpIHdyaXRlcyBzdGF0aWMg
aW5pdF9yZWdzIGRlZmF1bHRzIHdoaWxlIGxlYXZpbmcKZXhpc3RpbmcgaGFyZHdhcmUgbSBhbmQg
ZnJhYyBpbnRhY3QsIGEgbGF0ZXIgY2xrX3NldF9yYXRlKCkgZm9yIHRoYXQKc2FtZSByYXRlIHJl
dHVybnMgZWFybHkgaW4gY2xrX2NvcmVfc2V0X3JhdGVfbm9sb2NrKCkgd2l0aG91dCBjYWxsaW5n
Ci5zZXRfcmF0ZSgpLgoKbWVzb25fY2xrX3BsbF9lbmFibGUoKSB0aGVuIHRyaWVzIHRvIGxvY2sg
dGhlIFBMTCB3aXRoIG1pc21hdGNoZWQgYW5hbG9nCmxvb3AgcGFyYW1ldGVycywgd2hpY2ggY2Fu
IG1ha2UgbWVzb25fY2xrX3BsbF93YWl0X2xvY2soKSB0aW1lIG91dCB3aXRoCi1FSU8gb3IgbGVh
dmUgdGhlIGNsb2NrIHVuc3RhYmxlLgoKQ2FsbGluZyBwcmVwYXJlX2xvY2soKSBpbnNpZGUgbWVz
b25fY2xrX3BsbF9lbmFibGUoKSB3aGlsZSB0aGUgUExMIGlzCmhlbGQgaW4gcmVzZXQsIHJlYWRp
bmcgbSBhbmQgZnJhYyB2aWEgbWVzb25fcGFybV9yZWFkKCksIHdvdWxkIGVuc3VyZQpldmVyeSBs
b2NrIGF0dGVtcHQgaGFzIG1hdGNoaW5nIGFuYWxvZyBzZXR0aW5ncy4KCi0tIApTYXNoaWtvIEFJ
IHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTItYW1sX3Bs
bF9jbG9jay12Mi0wLWUyM2I2MGU4YTNkOEBhbGllbC5mcj9wYXJ0PTkKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBs
aXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
