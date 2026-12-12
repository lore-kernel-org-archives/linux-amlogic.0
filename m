Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 721C7606A31A
	for <linux-amlogic@archiver.kernel.org>; Sat, 12 Dec 2026 21:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JLInAgmW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXX8HKB1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uMTIWgUguwpLVxsfCqfNtMK7EBmJytS7GZ1jsoIJPt4=; b=JLInAgmWT9EiO3Bab7T8BLaHrJ
	LIwvbBQtemt6CpIl6JUFzbeyGtsBdnot+3UMF9O5BsJ4isCoitpMP3APWAu7BYMtSD+sF2XP1yV3f
	8ujS+JFgn1OJZyHTlfo47cCVWU7DsNzr4HEGAWNJ7BvRZNGjOhAlIWtI/IBmktk8uyf617bUTa7LN
	KgYqUKdp6nHg4C1Ur/JZwP7ERIYPJFoS6gZpdDciyN9npfsxvb9wnk6SL+VtKYQby/mbTnc4c9Hrn
	R2XzqMtxkdAzD5x7LRJnQC9163Sls3lQh+16D0SDuV0g503ZG7/SxO7x4NN39vXFhXXJgmejxdDrH
	wY/D9xzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcUDz-00000003eAH-0SIo;
	Sat, 12 Dec 2026 21:01:47 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcUDx-00000003eAB-3bwA
	for linux-amlogic@lists.infradead.org;
	Sat, 12 Dec 2026 21:01:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 83A77419C9;
	Sat, 12 Dec 2026 21:01:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A0C81F01562;
	Sat, 12 Dec 2026 21:01:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797109305;
	bh=OB+MOVrPMSrFCqX6uMrqR2vvaWCTWSRKpQiitb0gQKM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gXX8HKB1A9Sjqpn9OdFBhnOwJwVPGwcYOQaXBAM4pSQxr23kE5NQNvp57si9ccDth
	 wEHKqByZ0Kvn2Bf6/aw7+nIf4r0y5ZhsCW68QJJbaycRs5EYlbu5KIKOGrEPqjEyQN
	 umJepvoncbdoWJhidb6jY6B/kt4O/4aOriazE7DUZKyP8gwwRMovtmRvIGSn96QVWE
	 U/RyjvOMbAsY0FyRwy9kcu8jOmaXQ0pZBNTJdRksey3v5VdjsyGdQC8fp7fjmYCXMM
	 2ToAwNlcW6fltjqwyQT6c9KBaeLemDg0A8+HM8nUdePoHUkbTuZ2usgiHLKr+EbTM8
	 bYvFsw22doSTw==
Message-ID: <sashiko-outbox-266014@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC/RFT v2 14/18] drm/meson: add legacy clkc provider
 lookup for old DTs
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261212-aml_pll_clock-v2-14-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-14-e23b60e8a3d8@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 21:01:43 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSBkcm0vbWVzb246IGxlZ2Fj
eSBjbGtjIGxvb2t1cCBmYWlscyB3aXRoIC1FTk9ERVYgb24gRzEyQiBhbmQKICBTTTEKLSBbTWVk
aXVtXSBkcm0vbWVzb246IGxlZ2FjeSBjbG9jayBsb29rdXAgb3JkZXJlZCBhZnRlciBDQ0YgY29u
dmVyc2lvbgogIGJyZWFrcyBiaXNlY3QKLS0KCmNvbW1pdCA0OWI2ZjFkMWYwNmMyMGE0ZmVjMzgy
N2I4ZWVkNWRjNjQyYjViODlmCkF1dGhvcjogUm9uYWxkIENsYXZlYXUgPGxpbnV4LWtlcm5lbC1k
ZXZAYWxpZWwuZnI+Cgpkcm0vbWVzb246IGFkZCBsZWdhY3kgY2xrYyBwcm92aWRlciBsb29rdXAg
Zm9yIG9sZCBEVHMKClRoaXMgY29tbWl0IGFkZHMgYSBmYWxsYmFjayBwYXRoIGluIG1lc29uX2Ry
bV9nZXRfY2xrcygpIHRoYXQgbG9va3MgdXAKdmlkZW8gY2xvY2tzIGRpcmVjdGx5IGZyb20gdGhl
IGNsb2NrIGNvbnRyb2xsZXIgbm9kZSB1c2luZyBwZXItU29DIGNsb2NrCklEIHRhYmxlcyB3aGVu
IHRoZSBWUFUgRFQgbm9kZSBsYWNrcyBjbG9jay1uYW1lcy4KCj4gZGlmZiAtLWdpdCBhL2RyaXZl
cnMvZ3B1L2RybS9tZXNvbi9tZXNvbl9kcnYuYyBiL2RyaXZlcnMvZ3B1L2RybS9tZXNvbi9tZXNv
bl9kcnYuYwo+IGluZGV4IDkwOWI2ZjE4YTFhODIuLjVjZGViZGUwZjkyNGQgMTAwNjQ0Cj4gLS0t
IGEvZHJpdmVycy9ncHUvZHJtL21lc29uL21lc29uX2Rydi5jCj4gKysrIGIvZHJpdmVycy9ncHUv
ZHJtL21lc29uL21lc29uX2Rydi5jCgpbIC4uLiBdCgo+IEBAIC0yMTYsNyArMjYzLDEwIEBAIHN0
YXRpYyBpbnQgbWVzb25fZHJtX2dldF9jbGtzKHN0cnVjdCBkZXZpY2UgKmRldiwgc3RydWN0IG1l
c29uX2RybSAqcHJpdikKPiAgCWlmIChvZl9wcm9wZXJ0eV9wcmVzZW50KGRldi0+b2Zfbm9kZSwg
ImNsb2NrLW5hbWVzIikpCj4gIAkJcmV0dXJuIGRldm1fY2xrX2J1bGtfZ2V0KGRldiwgTUVTT05f
Q0xLX0NPVU5ULCBwcml2LT5jbGtzKTsKPiAgCj4gLQlyZXR1cm4gMDsKPiArCS8qIERUIGxlZ2Fj
eSAoZG93bnN0cmVhbSwgVS1Cb290KSAqLwo+ICsJZGV2X3dhcm5fb25jZShkZXYsICJubyBjbG9j
a3MgaW4gRFQsIHVzaW5nIGxlZ2FjeSBjbGtjIHByb3ZpZGVyIGxvb2t1cFxuIik7Cj4gKwlyZXR1
cm4gbWVzb25fZHJtX2dldF9wcm92aWRlcl9jbGtzKGRldiwgbWF0Y2gtPmNsa2NfY29tcGF0LAo+
ICsJCQkJCSAgIG1hdGNoLT5jbGtfaWRzLCBwcml2KTsKPiAgfQoKW1NldmVyaXR5OiBNZWRpdW1d
CkRvZXMgYWRkaW5nIHRoaXMgZmFsbGJhY2sgYWZ0ZXIgY29tbWl0ICJkcm0vbWVzb246IHZjbGs6
IGNvbnZlcnQgdG8gQ0NGIgpicmVhayBnaXQgYmlzZWN0YWJpbGl0eSBvbiBhbGwgTWVzb24gYm9h
cmRzPwoKQXQgY29tbWl0ICJkcm0vbWVzb246IHZjbGs6IGNvbnZlcnQgdG8gQ0NGIiwgbWVzb25f
dmNsay5jIGFscmVhZHkgZHJpdmVzCnRoZSB2aWRlbyBjbG9ja3MgdGhyb3VnaCBDQ0YgdXNpbmcg
cHJpdi0+Y2xrc1tdLCB3aGlsZSBubyBpbi10cmVlIEFtbG9naWMKRFRTIGRlZmluZXMgY2xvY2st
bmFtZXMgb24gdGhlIFZQVSBub2RlIHlldC4gIFdpdGggbWVzb25fZHJtX2dldF9jbGtzKCkKcmV0
dXJuaW5nIDAgYW5kIGxlYXZpbmcgcHJpdi0+Y2xrc1tdLmNsayBOVUxMLCB2aWRlbyBvdXRwdXQg
YnJlYWtzLgoKU2luY2UgdGhpcyBjb21taXQgb25seSBkZXBlbmRzIG9uIGNvbW1pdCAiZHJtL21l
c29uOiBhZGQgY2xvY2sgZW51bSBhbmQKbmFtZSB0YWJsZSIsIG9yZGVyaW5nIGl0IGJlZm9yZSBj
b21taXQgImRybS9tZXNvbjogdmNsazogY29udmVydCB0byBDQ0YiCndvdWxkIGtlZXAgdGhlIHNl
cmllcyBiaXNlY3RhYmxlLgoKWyAuLi4gXQoKPiBAQCAtNTY4LDIwICs2MTgsMjggQEAgc3RhdGlj
IHZvaWQgbWVzb25fZHJ2X3JlbW92ZShzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2KQoKWyAu
Li4gXQoKPiAgc3RhdGljIHN0cnVjdCBtZXNvbl9kcm1fbWF0Y2hfZGF0YSBtZXNvbl9kcm1fZzEy
YV9kYXRhID0gewo+ICAJLmNvbXBhdCA9IFZQVV9DT01QQVRJQkxFX0cxMkEsCj4gIAkuYWZiY2Rf
b3BzID0gJm1lc29uX2FmYmNkX2cxMmFfb3BzLAo+ICsJLmNsa19pZHMgPSAmZzEyYV9oZG1pX2Ns
a19pZHMsCj4gKwkuY2xrY19jb21wYXQgPSAiYW1sb2dpYyxnMTJhLWNsa2MiLAo+ICB9OwoKW1Nl
dmVyaXR5OiBIaWdoXQpXaWxsIHRoZSBsZWdhY3kgY2xrYyBsb29rdXAgZmFpbCB3aXRoIC1FTk9E
RVYgb24gRzEyQiBhbmQgU00xIGJvYXJkcz8KCkcxMkEsIEcxMkIsIGFuZCBTTTEgYWxsIHNoYXJl
IGNvbXBhdGlibGUgPSAiYW1sb2dpYyxtZXNvbi1nMTJhLXZwdSIgZnJvbQptZXNvbi1nMTItY29t
bW9uLmR0c2kgYW5kIG1hdGNoIG1lc29uX2RybV9nMTJhX2RhdGEuICBIb3dldmVyLAptZXNvbi1n
MTJiLmR0c2kgYW5kIG1lc29uLXNtMS5kdHNpIG92ZXJyaWRlIHRoZSBjbG9jayBjb250cm9sbGVy
CmNvbXBhdGlibGUgdG8gImFtbG9naWMsZzEyYi1jbGtjIiBhbmQgImFtbG9naWMsc20xLWNsa2Mi
IHJlc3BlY3RpdmVseS4KCkJlY2F1c2UgbWVzb25fZHJtX2dldF9jbGsoKSBwYXNzZXMgb25seSBj
bGtjX2NvbXBhdCB0bwpvZl9maW5kX2NvbXBhdGlibGVfbm9kZSgpLCBpdCByZXR1cm5zIEVSUl9Q
VFIoLUVOT0RFVikgb24gRzEyQiBhbmQgU00xCndoZW4gY2xvY2stbmFtZXMgaXMgYWJzZW50LCBh
Ym9ydGluZyBwcm9iZSBpbiBtZXNvbl9kcnZfYmluZF9tYXN0ZXIoKS4KTWF0Y2hpbmcgYSBsaXN0
IG9mIGNvbXBhdGlibGVzIHZpYSBvZl9maW5kX21hdGNoaW5nX25vZGUoKSB3b3VsZCBmaXggdGhp
cy4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hz
ZXQvMjAyNjEyMTItYW1sX3BsbF9jbG9jay12Mi0wLWUyM2I2MGU4YTNkOEBhbGllbC5mcj9wYXJ0
PTE0CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51
eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcK
aHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2lj
Cg==
