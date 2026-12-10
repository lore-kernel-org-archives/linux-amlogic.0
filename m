Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F473606A31D
	for <linux-amlogic@archiver.kernel.org>; Thu, 10 Dec 2026 11:50:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IT7LJay9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPt0b50w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EesnoSRwYfDk+hZEQaqwxWIwgW2HpwRuS0rvBiipUns=; b=IT7LJay9OJo7bFTzWlbj34nFh4
	1bbFFdqa6/XFNooy4uBqt2MvoIu9yqZbOumjmuvwAM0jdQaH7xa7z3SXeNS8nH/I901jiPgcUJ3Sl
	oTfgAVxNXxciNWPbKJbWQA4G7ngISuZMbcZuXYBwKj+oPd43r6aVZuzs+K4c2HZKkchcMxQwCvjyr
	KaQT7oE6p1R/M/O0JBwGjw4va4WDv3tETHq+ieIOpPgtfH7uQMh4pRnF/wFPzrbBNff4N40NPRGL1
	mL87k//5XxNdyubuP7bDdhvoQUxKiFh/SrAecg4jkxIMu8cJanpXqgN+OBjquQ/80I4fnlYUqtYOl
	Myy0OZXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcfj-0000000EqVR-3mFR;
	Thu, 10 Dec 2026 11:50:51 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcfi-0000000EqUq-2Vts
	for linux-amlogic@lists.infradead.org;
	Thu, 10 Dec 2026 11:50:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 019F362739;
	Thu, 10 Dec 2026 11:50:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 664CF1F0092B;
	Thu, 10 Dec 2026 11:50:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903449;
	bh=u8t3rN9yVRr64rp5912w57N6AafSjeNHQjGiJRcF+VI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CPt0b50wrb4qr/BIR0krfDmYPAAHIh6rEmuQGPxIAKD38sVn/KZPDzx/GVcKO+VXP
	 1Cb/QcdGO/cYfhwhkJBi83WrdGSnUO4hzT4nf9Kh3syQ8qBiKGvJQWBgnN/4m9oZp/
	 mk/8ZtgpFLxFW5woVTVMP/KSiM0/HylgHd4tQGXBZwB0aFZoMUmkpUsk9I1rD/S57g
	 ubYr56R1MfqQu+Jnxp4JzMBge6Ix4fqNtVb+JmL6VC7cfuopCcyQ8T8JFmCKrKAgaU
	 egf7fjq4X7azOy/g4CA2k4oQtBpVWKLcOnhI7FsAfaUj0IBx1OoT3wkTJ4Mbnd3Ii9
	 gaHbh/HXLQOtw==
Message-ID: <sashiko-outbox-260948@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 02/14] clk: divider: Add CLK_DIVIDER_INVALID_ZERO
 flag
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261210-meson_refactor_n-v4-2-c9c808b4a7ad@amlogic.com>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-2-c9c808b4a7ad@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 11:50:48 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIGNsazogZGl2aWRlcjogZGl2
aWRlLWJ5LXplcm8gaW4gZGl2aWRlcl9nZXRfdmFsKCkgb24gemVybwogIHJlY2FsY19yYXRlCi0t
Cgpjb21taXQgMjRmNjdhMTg3YjNhNDNiZmY2ODA4MzZiNDNmNGQ5NDdkNWI2NGJmOApBdXRob3I6
IEppYW4gSHUgPGppYW4uaHVAYW1sb2dpYy5jb20+CgpjbGs6IGRpdmlkZXI6IEFkZCBDTEtfRElW
SURFUl9JTlZBTElEX1pFUk8gZmxhZwoKVGhpcyBjb21taXQgYWRkcyB0aGUgQ0xLX0RJVklERVJf
SU5WQUxJRF9aRVJPIGZsYWcgc28gZGl2aWRlciBjbG9ja3Mgd2hlcmUKYSB6ZXJvIGRpdmlzb3Ig
aXMgaW52YWxpZCByZXR1cm4gMCBmcm9tIGRpdmlkZXJfcmVjYWxjX3JhdGUoKSBhbmQgLUVJTlZB
TApmcm9tIGRpdmlkZXJfcm9fZGV0ZXJtaW5lX3JhdGUoKS4KCj4gZGlmZiAtLWdpdCBhL2RyaXZl
cnMvY2xrL2Nsay1kaXZpZGVyLmMgYi9kcml2ZXJzL2Nsay9jbGstZGl2aWRlci5jCj4gaW5kZXgg
NzMxZWIwMGY3YmVkZS4uY2M5ZjVjYzY3ZDRkMyAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL2Nsay9j
bGstZGl2aWRlci5jCj4gKysrIGIvZHJpdmVycy9jbGsvY2xrLWRpdmlkZXIuYwo+IEBAIC0xNTIs
NiArMTUyLDkgQEAgdW5zaWduZWQgbG9uZyBkaXZpZGVyX3JlY2FsY19yYXRlKHN0cnVjdCBjbGtf
aHcgKmh3LCB1bnNpZ25lZCBsb25nIHBhcmVudF9yYXRlLAo+ICAKPiAgCWRpdiA9IF9nZXRfZGl2
KHRhYmxlLCB2YWwsIGZsYWdzLCB3aWR0aCk7Cj4gIAlpZiAoIWRpdikgewo+ICsJCWlmIChmbGFn
cyAmIENMS19ESVZJREVSX0lOVkFMSURfWkVSTykKPiArCQkJcmV0dXJuIDA7Cj4gKwo+ICAJCVdB
Uk4oMSwgIiVzOiBaZXJvIGRpdmlzb3IgYW5kIENMS19ESVZJREVSX0FMTE9XX1pFUk8gbm90IHNl
dFxuIiwKPiAgCQkgICAgIGNsa19od19nZXRfbmFtZShodykpOwo+ICAJCXJldHVybiBwYXJlbnRf
cmF0ZTsKCltTZXZlcml0eTogSGlnaF0KQ2FuIHJldHVybmluZyAwIGZyb20gZGl2aWRlcl9yZWNh
bGNfcmF0ZSgpIHRyaWdnZXIgYSBkaXZpZGUtYnktemVybyBpbgpkaXZpZGVyX2dldF92YWwoKT8K
CldoZW4gY2xrX3NldF9yYXRlKCkgdXBkYXRlcyBhbiBhbmNlc3RvciB3aGlsZSBhIHdyaXRhYmxl
IGRpdmlkZXIgd2l0aApDTEtfRElWSURFUl9JTlZBTElEX1pFUk8gKG9yIGEgd3JpdGFibGUgZGl2
aWRlciBiZW5lYXRoIGl0KSBoYXMgYSB6ZXJvCmRpdmlzb3IsIGNsa19jYWxjX3N1YnRyZWUoKSBz
dG9yZXMgMCBpbiBjaGlsZC0+bmV3X3JhdGUgYW5kCmNsa19jaGFuZ2VfcmF0ZSgpIHRoZW4gY2Fs
bHMgY29yZS0+b3BzLT5zZXRfcmF0ZSgpIHdpdGggcmF0ZSA9PSAwLgoKY2xrX2RpdmlkZXJfc2V0
X3JhdGUoKSBwYXNzZXMgdGhhdCAwIGRpcmVjdGx5IHRvIGRpdmlkZXJfZ2V0X3ZhbCgpLCB3aGlj
aApkb2VzIG5vdCBndWFyZCBhZ2FpbnN0IGEgemVybyByYXRlOgoKZHJpdmVycy9jbGsvY2xrLWRp
dmlkZXIuYzpkaXZpZGVyX2dldF92YWwoKSB7CiAgICAuLi4KCWRpdiA9IERJVl9ST1VORF9VUF9V
TEwoKHU2NClwYXJlbnRfcmF0ZSwgcmF0ZSk7CgoJaWYgKCFfaXNfdmFsaWRfZGl2KHRhYmxlLCBk
aXYsIGZsYWdzKSkKCQlyZXR1cm4gLUVJTlZBTDsKICAgIC4uLgp9CgpPbiBhcmNoaXRlY3R1cmVz
IHRoYXQgdHJhcCBvbiBpbnRlZ2VyIGRpdmlzaW9uIGJ5IHplcm8gKG9yIHdpdGgKQ09ORklHX1VC
U0FOX0RJVl9aRVJPKSwgdGhpcyBjYXVzZXMgYSBrZXJuZWwgb29wcy4gIE9uIGFybTY0IHdpdGhv
dXQgVUJTQU4KdHJhcHBpbmcsIGRpdiBldmFsdWF0ZXMgdG8gMCBhbmQgX2lzX3ZhbGlkX2Rpdigp
IGFjY2VwdHMgaXQgd2hlbiB0YWJsZSBpcwpOVUxMIGFuZCBDTEtfRElWSURFUl9QT1dFUl9PRl9U
V08gaXMgdW5zZXQsIGNvcnJ1cHRpbmcgdGhlIGRpdmlkZXIuCgpSZXR1cm5pbmcgLUVJTlZBTCBm
cm9tIGRpdmlkZXJfZ2V0X3ZhbCgpIHdoZW4gIXJhdGUgKG9yICFkaXYpIGF2b2lkcyBib3RoLgoK
LS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8y
MDI2MTIxMC1tZXNvbl9yZWZhY3Rvcl9uLXY0LTAtYzljODA4YjRhN2FkQGFtbG9naWMuY29tP3Bh
cnQ9MgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGlu
dXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3Jn
Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dp
Ywo=
