Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C1A606A320
	for <linux-amlogic@archiver.kernel.org>; Wed, 16 Dec 2026 19:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OEL0yrMk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ls2e3e4S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kMvLclWYoUTgkQwrSORzfNpLZYKZYa+T6JM7DDWEqLw=; b=OEL0yrMktADmWX+RJYf/cqABxX
	wKSBs3vgwS2Vtzm3ia6PjgWt4Up+JE2xJ754q6UW6VWlvkoNdrIvlRdFlc6k3C9EQWO1Z2roqeWdt
	rRV8wdPp7pVbPiCB6K+yt/NRAslD8qNccBXa34l/Zhw9aD8nmszfY1mm2kjfCSbVoMbwmiyil6vHu
	ksA/golpI976oaXF0kJSq4DNcSdXH+Td/cQpyqZw5Y1wc3yrdiCr7RHHkvbB6pF/TC8a2jFzar918
	Te2tcRApl8CGKBFDXBNQRIdOtMlKoVdMF2oFdOUmZnRU6AZTx6WILO6ZBhBw2D/G+OOJnDO4oHaFl
	z6QaBRMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduY1-0000000EsrQ-14iz;
	Wed, 16 Dec 2026 19:20:21 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduY0-0000000EsrB-0T9Z
	for linux-amlogic@lists.infradead.org;
	Wed, 16 Dec 2026 19:20:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6514D60F73;
	Wed, 16 Dec 2026 19:20:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2EE61F01562;
	Wed, 16 Dec 2026 19:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448819;
	bh=anV5tQhYC0rdUIpiHwDkOKZiwfDSaxppqSS7DWOeA0A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ls2e3e4SCwW13S+3n43z7VVe9B1EazQQ4IrC/otR807bLxaB2sdl755vI5sykFmUb
	 GTjy1PFHvDQ/W/mMQo1weDGAkR19k8spk52s7FpS9vqEky+8mAdJXk4qPLJpa/YL4P
	 YnhSyQaw9O5pE9/GYMa8bZLDfvVSySbVb4e3yyEqhPj1UyRGNaRDxVf2wIsG71AX7p
	 LgPDkMCHYwOS7VVLv+aPED3HN3xNhatmFrRA22vnmJ0Og6gNheS9BVNbPmrXtUwHDU
	 /rYUelsiybfUAzDfBLyqZPRSN68v784+4ZXhCDLIkHB4Csw6hWrjC2j0+GOtMZeQwF
	 WBXb6vgDqJirg==
Message-ID: <sashiko-outbox-273737@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/8] dmaengine: amlogic: Allocate free_wq with devm
 to fix probe leak and remove order
To: "Lee Jones" <lee@kernel.org>, linux-amlogic@lists.infradead.org, dmaengine@vger.kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261216191002.2963792-5-lee@kernel.org>
References: <20261216191002.2963792-1-lee@kernel.org>
 <20261216191002.2963792-5-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 19:20:18 +0000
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gZG1hZW5naW5lOiBhbWxv
Z2ljOiByZW1vdmUoKSBraWxscyB0YXNrbGV0cyBiZWZvcmUgZGV2bSBJUlEKICB0ZWFyZG93bgot
LQoKY29tbWl0IDM5YmQ5ODYzOWZhZTVlMmRhZDYzNGNiOGYyMWU1NDkwNDIxMTk3MmQKQXV0aG9y
OiBMZWUgSm9uZXMgPGxlZUBrZXJuZWwub3JnPgoKZG1hZW5naW5lOiBhbWxvZ2ljOiBBbGxvY2F0
ZSBmcmVlX3dxIHdpdGggZGV2bSB0byBmaXggcHJvYmUgbGVhayBhbmQgcmVtb3ZlIG9yZGVyCgpU
aGlzIGNvbW1pdCBzd2l0Y2hlcyBhbWxfZG1hLT5mcmVlX3dxIGZyb20gYWxsb2Nfb3JkZXJlZF93
b3JrcXVldWUoKSB0bwpkZXZtX2FsbG9jX29yZGVyZWRfd29ya3F1ZXVlKCkgYW5kIGRyb3BzIHRo
ZSBleHBsaWNpdCBkZXN0cm95X3dvcmtxdWV1ZSgpCmNhbGwgZnJvbSBhbWxfZG1hX3JlbW92ZSgp
LgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9kbWEvYW1sb2dpYy1kbWEuYyBiL2RyaXZlcnMvZG1h
L2FtbG9naWMtZG1hLmMKPiBpbmRleCA2ODQxMjFkMTNmY2FiLi43OTFiZDgyNzQzZDMxIDEwMDY0
NAo+IC0tLSBhL2RyaXZlcnMvZG1hL2FtbG9naWMtZG1hLmMKPiArKysgYi9kcml2ZXJzL2RtYS9h
bWxvZ2ljLWRtYS5jCj4gQEAgLTYyMCw3ICs2MjAsNyBAQCBzdGF0aWMgaW50IGFtbF9kbWFfcHJv
YmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikKPiAgCWlmICghYW1sX2RtYSkKPiAgCQly
ZXR1cm4gLUVOT01FTTsKPiAgCj4gLQlhbWxfZG1hLT5mcmVlX3dxID0gYWxsb2Nfb3JkZXJlZF93
b3JrcXVldWUoImFtbF9kbWFfZnJlZSIsIDApOwo+ICsJYW1sX2RtYS0+ZnJlZV93cSA9IGRldm1f
YWxsb2Nfb3JkZXJlZF93b3JrcXVldWUoJnBkZXYtPmRldiwgImFtbF9kbWFfZnJlZSIsIDApOwo+
ICAJaWYgKCFhbWxfZG1hLT5mcmVlX3dxKQo+ICAJCXJldHVybiAtRU5PTUVNOwo+ICAKPiBAQCAt
NzEyLDcgKzcxMiw2IEBAIHN0YXRpYyB2b2lkIGFtbF9kbWFfcmVtb3ZlKHN0cnVjdCBwbGF0Zm9y
bV9kZXZpY2UgKnBkZXYpCj4gIAkJaWYgKGFtbF9jaGFuKQo+ICAJCQl0YXNrbGV0X2tpbGwoJmFt
bF9jaGFuLT52Y2hhbi50YXNrKTsKPiAgCX0KPiAtCWRlc3Ryb3lfd29ya3F1ZXVlKGFtbF9kbWEt
PmZyZWVfd3EpOwo+ICB9CgpbU2V2ZXJpdHk6IE1lZGl1bV0KQ2FuIGFuIGluLWZsaWdodCBpbnRl
cnJ1cHQgc3RpbGwgcmVzY2hlZHVsZSBhIHZjaGFuIHRhc2tsZXQgYWZ0ZXIKdGFza2xldF9raWxs
KCkgcmV0dXJucyBoZXJlPwoKQ1BVMCAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIENQVTEK
YW1sX2RtYV9yZW1vdmUoKQogIHRhc2tsZXRfa2lsbCgmdmNoYW4udGFzaykKICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIGFtbF9kbWFfaW50ZXJydXB0X2hhbmRsZXIoKQogICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICB2Y2hhbl9jb29raWVfY29tcGxldGUoKQogICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHRhc2tsZXRfc2NoZWR1bGUoJnZjaGFu
LnRhc2spCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGFtbF9kbWFfc3RhcnQo
KQpkZXZyZXNfcmVsZWFzZV9hbGwoKQogIGRtYV9hc3luY19kZXZpY2VfdW5yZWdpc3RlcigpCiAg
ZnJlZV9pcnEoKQogIGNsa19kaXNhYmxlX3VucHJlcGFyZSgpCiAgZGVzdHJveV93b3JrcXVldWUo
ZnJlZV93cSkKICBkZXZtX2tmcmVlKGFtbF9kbWEpCiAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICB2Y2hhbl9jb21wbGV0ZSgpICA8LS0gdXNlLWFmdGVyLWZyZWUKICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgYW1sX2RtYV9mcmVlX2Rlc2MoKQogICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIHF1ZXVlX3dvcmsoZnJlZV93cSwgLi4uKQoKVGhlIElS
USBzdGF5cyBhY3RpdmUgdW50aWwgZGV2cmVzX3JlbGVhc2VfYWxsKCkgcnVucyBhZnRlcgphbWxf
ZG1hX3JlbW92ZSgpLiAgTmVpdGhlciBkbWFfYXN5bmNfZGV2aWNlX3VucmVnaXN0ZXIoKSBub3Ig
ZnJlZV9pcnEoKQpraWxscyB2Y2hhbiB0YXNrbGV0cywgc28gYSByZXNjaGVkdWxlZCB0YXNrbGV0
IGNhbiB0b3VjaCBmcmVlZCBhbWxfZG1hCmFuZCBxdWV1ZSBvbnRvIHRoZSBkZXN0cm95ZWQgZnJl
ZV93cS4KCkluIGFkZGl0aW9uLCBhbWxfZG1hX3JlbW92ZSgpIGRvZXMgbm90IGhhbHQgYWN0aXZl
IGNoYW5uZWxzLCBzbyBhbgppbi1mbGlnaHQgSVJRIGNhbGxpbmcgYW1sX2RtYV9zdGFydCgpIGNh
biBjbGVhciB0aGUgaW50ZXJydXB0IG1hc2sgYW5kCnN0YXJ0IGEgbmV3IHRyYW5zZmVyIHRoYXQg
cnVucyBhY3Jvc3MgY2xrX2Rpc2FibGVfdW5wcmVwYXJlKCkuCgpGcmVlaW5nIHRoZSBJUlEgYW5k
IGhhbHRpbmcgYWN0aXZlIGNoYW5uZWxzIGJlZm9yZSBjYWxsaW5nCnRhc2tsZXRfa2lsbCgpIHdv
dWxkIGVuc3VyZSB0YXNrbGV0cyBmaW5pc2ggYmVmb3JlIGZyZWVfd3EgaXMgZGVzdHJveWVkLgoK
LS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8y
MDI2MTIxNjE5MTAwMi4yOTYzNzkyLTEtbGVlQGtlcm5lbC5vcmc/cGFydD00CgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxp
bmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmlu
ZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
