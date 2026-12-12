Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 432C3606A31A
	for <linux-amlogic@archiver.kernel.org>; Sat, 12 Dec 2026 12:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LTKJosDK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GhYwVryh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ax+sM/sg0Qop5W4y8f1qZLVrOjFyBCVCYUHQGR7Buek=; b=LTKJosDKa+oedQ09uN7AuGdkf9
	lP9xk61K1m271StXsUQnqkaJcN8yEg5hlPMIlRYByfBlpkUsazPUQmCPKpMHbS75ENROryuw4Gnzx
	/HTjDa95C/kOnrrT4252+AhTaD+VIdCdWRjIAYco9yxBeia3gmSaHGxXq/NmbBUZi6cWA3FftKG0V
	sujGYXeUA7cRjRdtSaZAy36RpFVmUVas4AorRcC4l8uM8ncXD5bypMEKgIdN8MskNZDuN9Oy+1FxP
	1DQkvFPENYLYc7CIMcZudH4W2GTIX79eHoI7bc2ef5mbh7oKxh4vMJq9PJOEWbgJEkPD7a9i1xjFy
	mLFCGdSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMY3-000000034eJ-06zz;
	Sat, 12 Dec 2026 12:49:59 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMY1-000000034dc-2ZtS
	for linux-amlogic@lists.infradead.org;
	Sat, 12 Dec 2026 12:49:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F3B8740B90;
	Sat, 12 Dec 2026 12:49:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B00061F00936;
	Sat, 12 Dec 2026 12:49:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797079796;
	bh=mOoYxb4A42i0INBtyNri4DbuRl1qG+a2VruX52X/Bsk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GhYwVryhpFCy2F6nFHob3/qONO1FX0dISEZPSxygUTBkjj0XLfZ5sSwF3Gh1uZVRL
	 02XmW2yZTumsPaNfpf4uDHg9EaxENEJd5yGEJ6Jh1MIfGlj3fRmq/T0QrC9AEOSmpY
	 j8UGBX1O/N2TjFxGMkRFCJvWDi2H1rx77C1fdjkPpwNot2rZenbw41E2ULBtXl9XY2
	 L2qBSGcsPpINy+6qxPaOaMn4Xd5T+MRlyV5GtJz5uu0uL61dB0C7XBtuNTGLUweU3X
	 SzUdqHW/kx2eHl5OIvgo6jIqyHrXLN1SzJJEuFRbJUqV8p4voXo3DKyHSnP3ufGo6O
	 MiWRy9eCqhwlA==
Message-ID: <sashiko-outbox-265550@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] media: ge2d: free the IRQ before releasing m2m_dev
To: "Lingfei Cheng" <chenglingfei@foxmail.com>
Cc: linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org, media-ci@linuxtv.org
In-Reply-To: <tencent_19455CFE4F15243398964E9868363613CF06@qq.com>
References: <tencent_19455CFE4F15243398964E9868363613CF06@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 12:49:56 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbWVkaWE6IGdlMmQ6IG1peGlu
ZyBkZXZtX3JlcXVlc3RfaXJxKCkgd2l0aCBtYW51YWwKICBkZXZtX2ZyZWVfaXJxKCkKLS0KCmNv
bW1pdCAxYWI1YzRiNjE1MjhmMzE3MzFkMjdkN2RhNjE1OGRmZjY2OWZiNzFiCkF1dGhvcjogTGlu
Z2ZlaSBDaGVuZyA8Y2hlbmdsaW5nZmVpQGZveG1haWwuY29tPgoKbWVkaWE6IGdlMmQ6IGZyZWUg
dGhlIElSUSBiZWZvcmUgcmVsZWFzaW5nIG0ybV9kZXYKClRoaXMgY29tbWl0IHNhdmVzIHRoZSBJ
UlEgbnVtYmVyIGluIHN0cnVjdCBtZXNvbl9nZTJkIGR1cmluZyBwcm9iZSBhbmQgY2FsbHMKZGV2
bV9mcmVlX2lycSgpIGJlZm9yZSB2NGwyX20ybV9yZWxlYXNlKCkgaW4gZ2UyZF9yZW1vdmUoKSBh
bmQgb24gdGhlCnJlbF9tMm0gZXJyb3IgcGF0aCBpbiBnZTJkX3Byb2JlKCkuCgo+IGRpZmYgLS1n
aXQgYS9kcml2ZXJzL21lZGlhL3BsYXRmb3JtL2FtbG9naWMvbWVzb24tZ2UyZC9nZTJkLmMgYi9k
cml2ZXJzL21lZGlhL3BsYXRmb3JtL2FtbG9naWMvbWVzb24tZ2UyZC9nZTJkLmMKPiBpbmRleCBj
NWRjMDM5MDVjZTBmLi40MTgxODc1YmE2ZjVhIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvbWVkaWEv
cGxhdGZvcm0vYW1sb2dpYy9tZXNvbi1nZTJkL2dlMmQuYwo+ICsrKyBiL2RyaXZlcnMvbWVkaWEv
cGxhdGZvcm0vYW1sb2dpYy9tZXNvbi1nZTJkL2dlMmQuYwoKWyAuLi4gXQoKPiBAQCAtMTAwOSw2
ICsxMDExLDcgQEAgc3RhdGljIGludCBnZTJkX3Byb2JlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2Ug
KnBkZXYpCj4gIAlyZXR1cm4gMDsKPiAgCj4gIHJlbF9tMm06Cj4gKwlkZXZtX2ZyZWVfaXJxKCZw
ZGV2LT5kZXYsIGdlMmQtPmlycSwgZ2UyZCk7Cj4gIAl2NGwyX20ybV9yZWxlYXNlKGdlMmQtPm0y
bV9kZXYpOwo+ICByZWxfdmRldjoKPiAgCXZpZGVvX2RldmljZV9yZWxlYXNlKGdlMmQtPnZmZCk7
Cj4gQEAgLTEwMjUsNiArMTAyOCw3IEBAIHN0YXRpYyB2b2lkIGdlMmRfcmVtb3ZlKHN0cnVjdCBw
bGF0Zm9ybV9kZXZpY2UgKnBkZXYpCj4gIAlzdHJ1Y3QgbWVzb25fZ2UyZCAqZ2UyZCA9IHBsYXRm
b3JtX2dldF9kcnZkYXRhKHBkZXYpOwo+ICAKPiAgCXZpZGVvX3VucmVnaXN0ZXJfZGV2aWNlKGdl
MmQtPnZmZCk7Cj4gKwlkZXZtX2ZyZWVfaXJxKCZwZGV2LT5kZXYsIGdlMmQtPmlycSwgZ2UyZCk7
Cj4gIAl2NGwyX20ybV9yZWxlYXNlKGdlMmQtPm0ybV9kZXYpOwo+ICAJdjRsMl9kZXZpY2VfdW5y
ZWdpc3RlcigmZ2UyZC0+djRsMl9kZXYpOwo+ICAJY2xrX2Rpc2FibGVfdW5wcmVwYXJlKGdlMmQt
PmNsayk7CgpbU2V2ZXJpdHk6IExvd10KU2hvdWxkIHRoaXMgYXZvaWQgbWl4aW5nIGRldm1fcmVx
dWVzdF9pcnEoKSB3aXRoIG1hbnVhbCBkZXZtX2ZyZWVfaXJxKCk/CgpDYWxsaW5nIGRldm1fZnJl
ZV9pcnEoKSB1bmNvbmRpdGlvbmFsbHkgaW4gZ2UyZF9yZW1vdmUoKSBhbmQgb25seSBhdCByZWxf
bTJtCmluIGdlMmRfcHJvYmUoKSBkZWZlYXRzIGRldnJlcyBsaWZldGltZSBtYW5hZ2VtZW50IGFu
ZCBsZWF2ZXMgcHJvYmUgZXJyb3IKdGVhcmRvd24gYXN5bW1ldHJpYzogZmFpbHVyZXMganVtcGlu
ZyB0byByZWxfdmRldiwgdW5yZWdfdjRsMl9kZXYsIG9yCmRpc2FibGVfY2xrcyBzdGlsbCBkaXNh
YmxlIGdlMmQtPmNsayB3aGlsZSBnZTJkX2lzcigpIHJlbWFpbnMgcmVnaXN0ZXJlZC4KClJlcXVl
c3RpbmcgdGhlIElSUSB3aXRoIHJlcXVlc3RfaXJxKCkgYWZ0ZXIgY2xrX3ByZXBhcmVfZW5hYmxl
KCkgYW5kCnY0bDJfbTJtX2luaXQoKSBhbmQgcmVsZWFzaW5nIGl0IHdpdGggZnJlZV9pcnEoKSB3
b3VsZCBrZWVwIHRlYXJkb3duCnN5bW1ldHJpYyBhY3Jvc3MgcmVtb3ZhbCBhbmQgYWxsIHByb2Jl
IGVycm9yIHBhdGhzLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5k
ZXYvIy9wYXRjaHNldC90ZW5jZW50XzE5NDU1Q0ZFNEYxNTI0MzM5ODk2NEU5ODY4MzYzNjEzQ0Yw
NkBxcS5jb20/cGFydD0xCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmlu
ZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9s
aW51eC1hbWxvZ2ljCg==
