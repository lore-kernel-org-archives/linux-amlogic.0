Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE5F5606A31F
	for <linux-amlogic@archiver.kernel.org>; Tue, 29 Dec 2026 09:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L1ru4QpT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LeflZzgT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O9l8gfQRz45q7pTwdmL3enDZ4A2pA3OkPOtxf0pddg0=; b=L1ru4QpTv1/Z1y2AJt8qojVmNG
	cAmKORD66HLK1zpijRI49B1BIzOPAN30s/laYPGDqAgwdJQw2vhZatTq5ILY+Y2O6anGX6U0FmAYt
	3vqEQwqQgNKw6+WUF3ZChoYKONMLuBG1bZjT4fEKXyRXLFRnOdGfmeQdaoQfbk1FVwMOLrxwrik8a
	jFx4p2MgSJt38SVvD2M0mmtUYbAIpTcsffZzb2DqmxrhLA1EfMfqdyEv4GaQ+NOFqE4SHxfjkH6Ct
	S3hhquuFy6hFQ5LOaU+Qn2oRA7xF6xYrt57/99WUx+SoThzo0x7iCCpj7PML3OUSSuVOQCLxC+sc4
	6mbkwXfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiT7e-00000003hEz-2JJN;
	Tue, 29 Dec 2026 09:03:58 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiT7d-00000003hEo-0Zwe;
	Tue, 29 Dec 2026 09:03:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 97A68605D9;
	Tue, 29 Dec 2026 09:03:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E198B1F000DA;
	Tue, 29 Dec 2026 09:03:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798535036;
	bh=LNMo6VEewKLYj73bwMl0Y2or5Sx0h2xhOqirew4CZyA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LeflZzgT4FUmAR+jKszvyBVmIazS3/i7RlcX7L9exmwpWIrM7NKyhUXO8mG9zIg9W
	 MKKCVqXpGFOWM7UCtejhqNkf3VxwluIqshviOXWXS7LvUa3R4qnIOshEbDPwLBT5ia
	 VEUvMvN9gYukSRyeq49ofW2JVsKxHXXZjXi4hcXfqB5s1SSTf4rmdhA/Nq3k0bzIib
	 5A/29dFoB3MAjVpT9CHatJWx7x9oRGLfYXbRula+Mx8Vc7aQWeNNzZiDdqD4tc52qM
	 G/CEHo+piX7Xp2ySYbrFrHlOH3Jzo9hJO7vM6BQ6ajiOrW0m/pKCrHxMZpC5Vt88oH
	 QHsclKxlp/AeQ==
Message-ID: <sashiko-outbox-291306@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/6] arm64: dts: amlogic: g12a: add CVBS DAC PHY
 support
To: "Cheng Li" <cheng.li@amlogic.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261229-cvbs-community-v3-5-04e920cf14ea@amlogic.com>
References: <20261229-cvbs-community-v3-0-04e920cf14ea@amlogic.com>
 <20261229-cvbs-community-v3-5-04e920cf14ea@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 09:03:55 +0000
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIGRybS9tZXNvbjogVUFGIG9m
IENWQlMgREFDIFBIWSBhbmQgbWVzb25fZHJtIGluCiAgbWVzb25fZW5jb2Rlcl9jdmJzX2RldGFj
aCgpCi0tCgpjb21taXQgZTE3OWRhYjFkYTM1MGZkNDNmZTFiYzkzNDhlZGQ1ZDQ5MDMwNzY1ZApB
dXRob3I6IENoZW5nIExpIDxjaGVuZy5saUBhbWxvZ2ljLmNvbT4KCmFybTY0OiBkdHM6IGFtbG9n
aWM6IGcxMmE6IGFkZCBDVkJTIERBQyBQSFkgc3VwcG9ydAoKVGhpcyBjb21taXQgYWRkcyB0aGUg
Y3Zic19kYWMgUEhZIG5vZGUgdG8gdGhlIEcxMkEgSEhJIHN5c2NvbiBhbmQKcmVmZXJlbmNlcyBp
dCBmcm9tIHRoZSBWUFUgbm9kZSB2aWEgcGh5cyBhbmQgcGh5LW5hbWVzLgoKPiBkaWZmIC0tZ2l0
IGEvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL21lc29uLWcxMi1jb21tb24uZHRzaSBiL2Fy
Y2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9tZXNvbi1nMTItY29tbW9uLmR0c2kKPiBpbmRleCA0
MzRkZjI1ZjYyNDdlLi44NGYyNTAwYTQ5MTU4IDEwMDY0NAo+IC0tLSBhL2FyY2gvYXJtNjQvYm9v
dC9kdHMvYW1sb2dpYy9tZXNvbi1nMTItY29tbW9uLmR0c2kKPiArKysgYi9hcmNoL2FybTY0L2Jv
b3QvZHRzL2FtbG9naWMvbWVzb24tZzEyLWNvbW1vbi5kdHNpCgpbIC4uLiBdCgo+IEBAIC0yMTc2
LDYgKzIxODQsOCBAQCB2cHU6IHZwdUBmZjkwMDAwMCB7Cj4gIAkJCSNhZGRyZXNzLWNlbGxzID0g
PDE+Owo+ICAJCQkjc2l6ZS1jZWxscyA9IDwwPjsKPiAgCQkJYW1sb2dpYyxjYW52YXMgPSA8JmNh
bnZhcz47Cj4gKwkJCXBoeXMgPSA8JmN2YnNfZGFjPjsKPiArCQkJcGh5LW5hbWVzID0gImN2YnMt
ZGFjIjsKPiAgCj4gIAkJCS8qIENWQlMgVkRBQyBvdXRwdXQgcG9ydCAqLwo+ICAJCQljdmJzX3Zk
YWNfcG9ydDogcG9ydEAwIHsKCltTZXZlcml0eTogSGlnaF0KQ2FuIHdpcmluZyBjdmJzX2RhYyB0
byB2cHUgdHJpZ2dlciBhIHVzZS1hZnRlci1mcmVlIG9mIHN0cnVjdCBwaHkgaW4KbWVzb25fZW5j
b2Rlcl9jdmJzX2RldGFjaCgpIHdoZW4gY3Zic19kYWMgaXMgdW5ib3VuZCB3aGlsZSAvZGV2L2Ry
aS9jYXJkMAppcyBvcGVuPwoKSW4gY29tbWl0ICJkcm0vbWVzb246IGN2YnM6IHN3aXRjaCB0byBQ
SFkgY29uc3VtZXIgQVBJIiwKbWVzb25fZW5jb2Rlcl9jdmJzX2dldF9waHkoKSBvYnRhaW5zIHRo
ZSBEVCBQSFkgd2l0aApkZXZtX3BoeV9vcHRpb25hbF9nZXQocHJpdi0+ZGV2LCAiY3Zicy1kYWMi
KSwgdHlpbmcgcGh5X3B1dCgpIHRvIHZwdSdzCmRldnJlcyBncm91cCByYXRoZXIgdGhhbiB0aGUg
RFJNIGRldmljZSBsaWZldGltZS4KCldpdGggZndfZGV2bGluayBtYWtpbmcgY3Zic19kYWMgYSBz
dXBwbGllciBvZiB2cHUsIHVuYmluZGluZyBjdmJzX2RhYwpmaXJzdCB1bmJpbmRzIHZwdSB2aWEg
dGFrZV9kb3duX2FnZ3JlZ2F0ZV9kZXZpY2UoKSAtPiBtZXNvbl9kcnZfdW5iaW5kKCkuCldpdGgg
L2Rldi9kcmkvY2FyZDAgb3BlbiwgZHJtX2Rldl9wdXQoKSBkZWZlcnMgZHJtX21vZGVfY29uZmln
X2NsZWFudXAoKSwKYW5kIG1lc29uX2VuY29kZXJfY3Zic19yZW1vdmUoKSBkb2VzIG5vdCBkZXRh
Y2ggdGhlIGJyaWRnZS4KCnRha2VfZG93bl9hZ2dyZWdhdGVfZGV2aWNlKCkgdGhlbiBydW5zIGRl
dnJlc19yZWxlYXNlX2dyb3VwKCksIHJlbGVhc2luZwp0aGUgUEhZIHJlZmVyZW5jZSB2aWEgZGV2
bV9waHlfcmVsZWFzZSgpIGFuZCBmcmVlaW5nIHByaXYgKHN0cnVjdAptZXNvbl9kcm0pLiAgY3Zi
c19kYWMgdGhlbiBmaW5pc2hlcyB1bmJpbmRpbmcgYW5kIGZyZWVzIHN0cnVjdCBwaHkgdmlhCnBo
eV9kZXN0cm95KCkuCgpXaGVuIHVzZXJzcGFjZSBsYXRlciBjbG9zZXMgL2Rldi9kcmkvY2FyZDAs
IGZpbmFsIGRybV9kZXZfcHV0KCkgcnVucwpkcm1fbW9kZV9jb25maWdfY2xlYW51cCgpIC0+IGRy
bV9lbmNvZGVyX2NsZWFudXAoKSAtPiBkcm1fYnJpZGdlX2RldGFjaCgpCi0+IG1lc29uX2VuY29k
ZXJfY3Zic19kZXRhY2goKSwgY2FsbGluZyBwaHlfZXhpdCgpIG9uIHRoZSBmcmVlZCBzdHJ1Y3QK
cGh5IGFuZCBkZXJlZmVyZW5jaW5nIGZyZWVkIHByaXYtPmRldiBpZiBwaHlfZXhpdCgpIGZhaWxz
LgoKTWFuYWdpbmcgdGhlIFBIWSByZWZlcmVuY2UgYW5kIHByaXZhdGUgZGF0YSB1c2VkIGR1cmlu
ZyB0ZWFyZG93biB3aXRoCmRybW0gaW5zdGVhZCBvZiBkZXZtIHdvdWxkIGtlZXAgdGhlbSBhbGl2
ZSB1bnRpbCBmaW5hbCBEUk0gY2xlYW51cC4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRw
czovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMjktY3Zicy1jb21tdW5pdHktdjMtMC0w
NGU5MjBjZjE0ZWFAYW1sb2dpYy5jb20/cGFydD01CgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1h
bWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
