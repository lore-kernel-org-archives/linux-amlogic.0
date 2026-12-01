Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F14BA606A329
	for <linux-amlogic@archiver.kernel.org>; Tue,  1 Dec 2026 03:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=csmtcCzX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfFko8l/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Y7cEtnqRiGQdLwPKXtDkJ1RadsghN+fWF7V1vErkQp0=; b=csmtcCzX/YgxSGaJlrJMIcc8O9
	l85serG54ms72xRUL+VzTDb/w5RgddzYcN3+LO1Gcu4mkmhmyQYX3Yz7Vg6Q6nuTdFL/42Tox0u8s
	clrYArRbT0oaaJwW7OKP82Lmb9Cr+GIcyBCJiGRRGgQmmXHLqAUZ1/aujq2DSQwJZsBWVt0Fw3u12
	xkKdLh7EtTxtvjWjBh1kVMEn/GJ8CWYBrK3kxo73neKdI4yxMDLx902wQ678OC8CVmfWxF1knTIAI
	hmORFOS0PprpAZtkn2y1toRe/Ct9ZbBZtJ+whqtbCaC3cNCon8EoOUiosoYJnMMKgpoZr1QH/QfsL
	8wQFPc2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYEhm-00000006TKi-0tUC;
	Tue, 01 Dec 2026 03:38:58 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYEhk-00000006TKZ-0AVy
	for linux-amlogic@lists.infradead.org;
	Tue, 01 Dec 2026 03:38:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AE846401B3;
	Tue,  1 Dec 2026 03:38:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 509901F00893;
	Tue,  1 Dec 2026 03:38:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796096335;
	bh=EYueSddQXqMGx2kuJ3Ay+hEYkHcc7bEQO4sAshSEN2A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OfFko8l/oiDvAvbSzBZSlqnYu9ZgCEdm3tJwtIvl5x6RQmA41XTPIk0WuHCWSRQcp
	 3B2GXPzAAqGO84sTYhazdhHG7lF6TcVpWnzrqqIkU5LU+6Fvq46Vh4kbLLmqvvVPcj
	 fHpjekqk+XExdSWovNdV7s2oIZa3oAHuJlwEcZmHXsnZ8fpPsr1F481y1P5Zg4xax8
	 KMnITT6d3uxsVCG4G88sI6UYDm40gMBVchFUGhBiBPAs9VA4bcWtVrc7BPGLTDDfPU
	 fHjKc8whiIlqYl80nPfyTPLAsKhOrSEGB0btH+4SY4ujPVejCV1w4SpwUgn+hIoev8
	 BIh5q7lHfmeVQ==
Message-ID: <sashiko-outbox-242454@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/3] pwm: meson: add the PWM count driver data
To: "Xianwei Zhao" <xianwei.zhao@amlogic.com>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261201-s6-s7-pwm-v6-2-703cc13d4da5@amlogic.com>
References: <20261201-s6-s7-pwm-v6-0-703cc13d4da5@amlogic.com>
 <20261201-s6-s7-pwm-v6-2-703cc13d4da5@amlogic.com>
Date: Tue, 01 Dec 2026 03:38:54 +0000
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcHdtOiBtZXNvbjogTUVTT05f
TlVNX1BXTVMgcmV0YWluZWQgYW5kIGxpdGVyYWwgMiB1c2VkIGluCiAgbWVzb25fcHdtX3Byb2Jl
KCkKLS0KCmNvbW1pdCA2ZWQ2ODc0NzIxM2EyOTVmZmE5NDJhNGUzNjA1NTNjYTUwZTFkZmZmCkF1
dGhvcjogWGlhbndlaSBaaGFvIDx4aWFud2VpLnpoYW9AYW1sb2dpYy5jb20+Cgpwd206IG1lc29u
OiBhZGQgdGhlIFBXTSBjb3VudCBkcml2ZXIgZGF0YQoKVGhpcyBjb21taXQgYWRkcyBhbiBucHdt
IGZpZWxkIHRvIHN0cnVjdCBtZXNvbl9wd21fZGF0YSwgc2V0cyBpdCB0byAyIGZvcgpleGlzdGlu
ZyB2YXJpYW50cywgYW5kIHJlcGxhY2VzIE1FU09OX05VTV9QV01TIHdpdGggY2hpcC0+bnB3bSBh
bmQKcGRhdGEtPm5wd20gaW4gY2xvY2sgaW5pdGlhbGl6YXRpb24gYW5kIHByb2JlLgoKPiBkaWZm
IC0tZ2l0IGEvZHJpdmVycy9wd20vcHdtLW1lc29uLmMgYi9kcml2ZXJzL3B3bS9wd20tbWVzb24u
Ywo+IGluZGV4IDNhMjhjODUzMDg5ZjguLmE0YjVmMzg3NzYwNzAgMTAwNjQ0Cj4gLS0tIGEvZHJp
dmVycy9wd20vcHdtLW1lc29uLmMKPiArKysgYi9kcml2ZXJzL3B3bS9wd20tbWVzb24uYwoKWyAu
Li4gXQoKPiBAQCAtNjk5LDkgKzcxMCwxMiBAQCBzdGF0aWMgaW50IG1lc29uX3B3bV9wcm9iZShz
dHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2KQo+ICB7Cj4gIAlzdHJ1Y3QgcHdtX2NoaXAgKmNo
aXA7Cj4gIAlzdHJ1Y3QgbWVzb25fcHdtICptZXNvbjsKPiArCWNvbnN0IHN0cnVjdCBtZXNvbl9w
d21fZGF0YSAqcGRhdGEgPSBvZl9kZXZpY2VfZ2V0X21hdGNoX2RhdGEoJnBkZXYtPmRldik7Cj4g
IAlpbnQgZXJyOwo+ICAKPiAtCWNoaXAgPSBkZXZtX3B3bWNoaXBfYWxsb2MoJnBkZXYtPmRldiwg
TUVTT05fTlVNX1BXTVMsIHNpemVvZigqbWVzb24pKTsKPiArCWlmIChwZGF0YS0+bnB3bSA+IDIp
Cj4gKwkJcmV0dXJuIC1FSU5WQUw7Cj4gKwljaGlwID0gZGV2bV9wd21jaGlwX2FsbG9jKCZwZGV2
LT5kZXYsIHBkYXRhLT5ucHdtLCBzaXplb2YoKm1lc29uKSk7CgpbU2V2ZXJpdHk6IExvd10KQXMg
cmVwb3J0ZWQgYnkgVXdlIEtsZWluZS1Lw7ZuaWcgb24gdjQgWzFdLCBjYW4gTUVTT05fTlVNX1BX
TVMgYmUgZHJvcHBlZAppbiB0aGlzIGNvbW1pdD8gIEl0IGlzIHN0aWxsIGRlZmluZWQgdG8gc2l6
ZQptZXNvbl9wd21fcGVyX2NoYW5uZWxfZGF0YVtdIGFuZCBtZXNvbi0+Y2hhbm5lbHNbXSwgd2hp
bGUKbWVzb25fcHdtX3Byb2JlKCkgY2hlY2tzIHBkYXRhLT5ucHdtID4gMiB1c2luZyBhIGxpdGVy
YWwgMiBpbnN0ZWFkIG9mCnNpemluZyBtZXNvbl9wd21fcGVyX2NoYW5uZWxfZGF0YVtdIGFuZCBt
ZXNvbi0+Y2hhbm5lbHNbXSB3aXRob3V0IHRoZQptYWNybyBhbmQgYm91bmRpbmcgYWdhaW5zdCBB
UlJBWV9TSVpFKCkuCgpbMV0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci9hdzAxT0FJeTRnR2pY
dkRJQG1vbm9jZXJvcwoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5k
ZXYvIy9wYXRjaHNldC8yMDI2MTIwMS1zNi1zNy1wd20tdjYtMC03MDNjYzEzZDRkYTVAYW1sb2dp
Yy5jb20/cGFydD0yCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJh
ZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51
eC1hbWxvZ2ljCg==
