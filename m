Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83367606A31A
	for <linux-amlogic@archiver.kernel.org>; Wed, 23 Dec 2026 03:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1sZI+tjY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQQkPQW6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5x8bl0TJ1dznJEz4qPpM5M1uc0XvDKS5c0aUdpDc8Gw=; b=1sZI+tjY5JaiimSGQKtyQXN/nA
	9qLH57n3FAEzZu8hE4BoM0NBr3kue9Fi18XRbSaM/nddIajPF/zgyDFkap0DWZt/vdgNJm1K99tf2
	Jke3i93u96TL4hlWwsxxBjPycXkCoyWOuPhz8fetKV/bFlKb4hmf4gPB2oFwxHRqygjeuhtqLSvk3
	M9jeAcsEvnlOhDv8P5bC7GALyb0XiF+CsHt7pwZR8T69eaMwf7h3hcfk8PxHnYl2sqELMz3UyeGyS
	cK8M08MJCipKw0N/MFag5QfokWpHNzfhhnbIePUH2AY0cl4v+tP6TmugbgdRJNxWINl5XNkqZP3Pz
	2Qytuxlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDHE-0000000CF6E-0y4s;
	Wed, 23 Dec 2026 03:44:39 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDEU-0000000CDCF-1Yw8
	for linux-amlogic@lists.infradead.org;
	Wed, 23 Dec 2026 03:41:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 40C0261CA9;
	Wed, 23 Dec 2026 03:41:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC31A1F000DC;
	Wed, 23 Dec 2026 03:41:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797997300;
	bh=XSHtiy1/ZIafRHcGI7aLFFUx7YNwoCDS4NPql+DYRCA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AQQkPQW6JOJ/sMVXSvkpVuYlA6b6qteX4vsW6NYSg0Cj20SQ8nEk6FbutOvbZtSgy
	 gPury8BjXz2nG+5GRVbaN/9U2ys0c0QtLjDlUQ8Fu5XuB2rq1vmHZePj8TH4VnPvtn
	 6POCFkL92CddFa/UxJBZUWWkpnPJZTMRw65siy5RwskIhbP9Wp2UgPRnQ607fkJPK3
	 QeE0vilPbUtP6XgUT2/yVTXZd4qIbZb6CB4xXh3MyEvHcBmuLlW2/69Ih61Q8zZp3g
	 WiPvHujx2Lk6giIQtXEyeUJfkGx/7q86IgLZJKJaulKE4m+pQ22d8bEYt7QQVg3m1n
	 J2H6T2B8VhCrw==
Message-ID: <sashiko-outbox-285395@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] mmc: meson-mx-sdio: Handle command IRQs in the
 IRQ thread
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: linux-amlogic@lists.infradead.org, linux-rt-devel@lists.linux.dev, neil.armstrong@linaro.org, linux-kernel@vger.kernel.org
In-Reply-To: <45cc385e0f4acb0495ead182cdf197e64780acda.1797996154.git.shanshanzhang711@gmail.com>
References: <cover.1797996154.git.shanshanzhang711@gmail.com>
 <45cc385e0f4acb0495ead182cdf197e64780acda.1797996154.git.shanshanzhang711@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:41:39 +0000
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbW1jOiBtZXNvbi1teC1z
ZGlvOiByZWdtYXBfc2V0X2JpdHMoKSBhbmQgdGhyZWFkZWQgSVJRIGxlYXZlCiAgc3RhbGUgQ01E
X0lOVAotLQoKY29tbWl0IDc3ZWEwNTYxNWJhZWZmYzMyNTFjNDJlMmI3NDRkODZlNDY0NzY4MzgK
QXV0aG9yOiBTaGFuU2hhblpoYW5nIDxzaGFuc2hhbnpoYW5nNzExQGdtYWlsLmNvbT4KCm1tYzog
bWVzb24tbXgtc2RpbzogSGFuZGxlIGNvbW1hbmQgSVJRcyBpbiB0aGUgSVJRIHRocmVhZAoKVGhp
cyBjb21taXQgcmVtb3ZlcyB0aGUgcHJpbWFyeSBoYXJkaXJxIGhhbmRsZXIgYW5kIG1vdmVzIElS
USBzdGF0dXMKcmVhZGluZywgcmVzcG9uc2UgcmVhZGluZywgYW5kIGludGVycnVwdCBhY2tub3ds
ZWRnbWVudCBpbnRvIHRoZSB0aHJlYWRlZApJUlEgaGFuZGxlciBzbyBzcGlubG9ja190IGxvY2tz
IGFyZSBubyBsb25nZXIgdGFrZW4gaW4gaGFyZGlycSBjb250ZXh0IG9uClBSRUVNUFRfUlQuCgo+
IGRpZmYgLS1naXQgYS9kcml2ZXJzL21tYy9ob3N0L21lc29uLW14LXNkaW8uYyBiL2RyaXZlcnMv
bW1jL2hvc3QvbWVzb24tbXgtc2Rpby5jCj4gaW5kZXggMWVlMGQyOGRiMTAwNS4uODNhZTEzMTA2
MDkyOSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL21tYy9ob3N0L21lc29uLW14LXNkaW8uYwo+ICsr
KyBiL2RyaXZlcnMvbW1jL2hvc3QvbWVzb24tbXgtc2Rpby5jCgpbIC4uLiBdCgo+IEBAIC02ODEs
OSArNjY1LDggQEAgc3RhdGljIGludCBtZXNvbl9teF9tbWNfcHJvYmUoc3RydWN0IHBsYXRmb3Jt
X2RldmljZSAqcGRldikKPiAgCQlnb3RvIGVycm9yX3VucmVnaXN0ZXJfc2xvdF9wZGV2Owo+ICAJ
fQo+ICAKPiAtCXJldCA9IGRldm1fcmVxdWVzdF90aHJlYWRlZF9pcnEoaG9zdC0+Y29udHJvbGxl
cl9kZXYsIGlycSwKPiAtCQkJCQltZXNvbl9teF9tbWNfaXJxLAo+IC0JCQkJCW1lc29uX214X21t
Y19pcnFfdGhyZWFkLCBJUlFGX09ORVNIT1QsCj4gKwlyZXQgPSBkZXZtX3JlcXVlc3RfdGhyZWFk
ZWRfaXJxKGhvc3QtPmNvbnRyb2xsZXJfZGV2LCBpcnEsIE5VTEwsCj4gKwkJCQkJbWVzb25fbXhf
bW1jX2lycSwgSVJRRl9PTkVTSE9ULAo+ICAJCQkJCU5VTEwsIGhvc3QpOwo+ICAJaWYgKHJldCkK
PiAgCQlnb3RvIGVycm9yX3VucmVnaXN0ZXJfc2xvdF9wZGV2OwoKW1NldmVyaXR5OiBNZWRpdW1d
CkNhbiBkZWZlcnJpbmcgdGhlIE1FU09OX01YX1NESU9fSVJRUyByZWFkIGFuZCBBQ0sgdG8gdGhl
IElSUSB0aHJlYWQgYWxsb3cKYSBkZWxheWVkIG1lc29uX214X21tY19pcnEoKSB0byBzdGVhbCBh
IG5ld2x5IHN0YXJ0ZWQgaG9zdC0+Y21kPwoKV2l0aCBoYW5kbGVyIHNldCB0byBOVUxMLCBpcnFf
ZGVmYXVsdF9wcmltYXJ5X2hhbmRsZXIoKSBvbmx5IG1hc2tzIHRoZQpsaW5lIGFuZCB3YWtlcyB0
aGUgSVJRIHRocmVhZCB3aXRob3V0IGNsYWltaW5nIGhvc3QtPmNtZCBvciBjbGVhcmluZwpNRVNP
Tl9NWF9TRElPX0lSUVNfQ01EX0lOVC4gIElmIGEgY29tbWFuZCBjb21wbGV0ZXMgcmlnaHQgYXMg
aXRzIHRpbWVvdXQKZmlyZXMsIFRJTUVSX1NPRlRJUlEgY2FuIHJ1biBiZWZvcmUgdGhlIHdva2Vu
IElSUSB0aHJlYWQgaXMgc2NoZWR1bGVkOgoKQ1BVMCAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBDUFUxCjxoYXJkaXJxPgogIGlycV9kZWZhdWx0X3ByaW1hcnlfaGFuZGxlcigpCiAg
ICB3YWtlIGlycSB0aHJlYWQgKENNRF9JTlQgc3RheXMgMSkKPHNvZnRpcnE+CiAgbWVzb25fbXhf
bW1jX3RpbWVvdXQoKQogICAgbWVzb25fbXhfbW1jX3Rha2VfY21kKGhvc3QpIFtjbWQxXQogICAg
cmVnbWFwX2NsZWFyX2JpdHMoLi4uX0NNRF9JTlRfRU4pCiAgICBtZXNvbl9teF9tbWNfcmVxdWVz
dF9kb25lKGNtZDEpCm1lc29uX214X21tY19zdGFydF9jbWQoY21kMikKICBob3N0LT5jbWQgPSBj
bWQyCiAgcmVnbWFwX3NldF9iaXRzKC4uLiwgQ01EX0lOVCkKICAgIC8qIHRtcCA9PSBvcmlnLCB3
cml0ZSBza2lwcGVkICovCiAgcmVnbWFwX3dyaXRlKC4uLiwgTUVTT05fTVhfU0RJT19TRU5EKQog
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIG1lc29uX214X21tY19pcnEoKQog
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgcmVnbWFwX3JlYWQoLi4uLCBJ
UlFTKSBbc3RhbGUgMV0KICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIG1l
c29uX214X21tY190YWtlX2NtZCgpIFtjbWQyXQogICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgZG1hX3VubWFwX3NnKC4uLikgPC0tIGFjdGl2ZSBETUEKCm1lc29uX214X21t
Y190aW1lb3V0KCkgZGlzYWJsZXMgTUVTT05fTVhfU0RJT19JUlFDX0FSQ19DTURfSU5UX0VOIHdp
dGhvdXQKQUNLaW5nIE1FU09OX01YX1NESU9fSVJRU19DTURfSU5ULgoKSW4gbWVzb25fbXhfbW1j
X3N0YXJ0X2NtZCgpLCByZWdtYXBfc2V0X2JpdHMoKSBmcm9tIDU5NDcyZThjMjk0MyAoIm1tYzoK
bWVzb24tbXgtc2RpbzogU3dpdGNoIHRvIHJlZ21hcCBmb3IgcmVnaXN0ZXIgYWNjZXNzIikgcGFz
c2VzCmZvcmNlX3dyaXRlID0gZmFsc2UgdG8gX3JlZ21hcF91cGRhdGVfYml0cygpLCBzbyB0aGUg
d3JpdGUtMS10by1jbGVhcgp3cml0ZSBpcyBza2lwcGVkIHdoZW5ldmVyIE1FU09OX01YX1NESU9f
SVJRU19DTURfSU5UIGlzIGFscmVhZHkgMS4KCklmIG1lc29uX214X21tY19zb2Z0X3Jlc2V0KCkg
ZG9lcyBub3QgY2xlYXIgTUVTT05fTVhfU0RJT19JUlFTX0NNRF9JTlQsCnRoZSBkZWxheWVkIElS
USB0aHJlYWQgc2VlcyB0aGUgc3RhbGUgYml0LCB0YWtlcyBjbWQyIHdpdGggc3RhbGUgc3RhdHVz
LApjYWxscyBkbWFfdW5tYXBfc2coKSB3aGlsZSBETUEgaXMgYWN0aXZlLCBhbmQgY29tcGxldGVz
IHRoZSByZXF1ZXN0CnByZW1hdHVyZWx5LCByaXNraW5nIERNQSB1c2UtYWZ0ZXItZnJlZSBhbmQg
ZGF0YSBjb3JydXB0aW9uLgoKVXNpbmcgcmVnbWFwX3dyaXRlX2JpdHMoKSBpbiBtZXNvbl9teF9t
bWNfc3RhcnRfY21kKCkgYW5kIEFDS2luZwpNRVNPTl9NWF9TRElPX0lSUVNfQ01EX0lOVCB1bmRl
ciBob3N0LT5pcnFfbG9jayBpbiBtZXNvbl9teF9tbWNfdGltZW91dCgpCndvdWxkIHByZXZlbnQg
YSBzdGFsZSBpbnRlcnJ1cHQgYml0IGZyb20gc3Vydml2aW5nIGludG8gdGhlIG5leHQgY29tbWFu
ZC4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hz
ZXQvY292ZXIuMTc5Nzk5NjE1NC5naXQuc2hhbnNoYW56aGFuZzcxMUBnbWFpbC5jb20/cGFydD0y
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1h
bWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0
cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
