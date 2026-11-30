Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD0FE606A31A
	for <linux-amlogic@archiver.kernel.org>; Mon, 30 Nov 2026 22:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QGCvATBp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1uNb/Ou
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jFeRxyLZELTqVbIeZRRmrE8+E4YANwdC7Ml/CfGnI1E=; b=QGCvATBp54ql+pz209b/MteAQQ
	zyDLNGik/vzMIJFeBPrXyKUcRWnRJWUN0U3owtcuwRt4bnaqmw0a5+227xmphBBKgh5YblCOgZ6sF
	VgRvzo6u4H2aDpa9QL744i+ChmETl9/9dgnUTn4rQWEZYsfIsIKK/gmzYtvsy5mbxOHx8t+U03YN8
	sRB8aiUbIg2U/+EChTLsvF5XzGtFlslpEIEGRT3xuAr401KXgrRqXUQ/M2T6uZ+99SDBKrO2OSpmW
	1e1h/w0CywolIFOUNAFW7s33DLkyT6viuzeWNDiKFGpsUD020e6BcL9ENApBhukwnJmS7/VqCDQEa
	Cu/RYCjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9dg-00000005xfq-3OFG;
	Mon, 30 Nov 2026 22:14:24 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9df-00000005xfk-0opd
	for linux-amlogic@lists.infradead.org;
	Mon, 30 Nov 2026 22:14:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9176760252;
	Mon, 30 Nov 2026 22:14:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2073D1F00897;
	Mon, 30 Nov 2026 22:14:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796076862;
	bh=VrMuDs+iLdvPKFqWDNhnj+L8vlFRFZEpM9S5SPAuukY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R1uNb/OuvoEHDBVvADI/BAd0OBI1D2h/g6q0zwiSmQ20fi7AGmYQzekbX/J+ZaHa0
	 8ngxNJgJPnDxnlPRDn1rIoO2lfHcJPEFf7VkVML8X2vJYar1ShZux2TsGp4J9NP+31
	 hZzoRXg3e4r0aN9R1nnxycJA+1oqqjiUSiL47W5ghk4jtQ8D89X/hmBFtslZKfUOEP
	 Z7eQ9c+3W6l9AhTETPimuS/Iurtcjuv0P5EJBcVCQoAlipDykBWvp5vNoNzPBndOx2
	 7KhgFvSOusWQCewyKMHAo6CuXGQoa/GN6r1gaeY7L7i1a54IMMNs4WxD2O5GX1wPOd
	 v7GQV6BfVS81g==
Message-ID: <sashiko-outbox-242088@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/8] drm/meson: serialize OSD state updates with the IRQ
To: "Guillaume La Roque" <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261130-meson-g12a-osd2-v1-7-aa982300c20e@baylibre.com>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
 <20261130-meson-g12a-osd2-v1-7-aa982300c20e@baylibre.com>
Date: Mon, 30 Nov 2026 22:14:21 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gZHJtL21lc29uOiBtaXNz
aW5nIGV2ZW50X2xvY2sgYXJvdW5kIG9zZFswXSBkaXNhYmxlIGluCiAgbWVzb25fY3J0Y19hdG9t
aWNfZGlzYWJsZSgpCi0tCgpjb21taXQgZTBkYjFlYTk4NGQ1YjlkMTNjZTk4ODgxN2U3OTFmNjE2
OWVlZjAwZgpBdXRob3I6IEd1aWxsYXVtZSBMYSBSb3F1ZSA8Z2xhcm9xdWVAYmF5bGlicmUuY29t
PgoKZHJtL21lc29uOiBzZXJpYWxpemUgT1NEIHN0YXRlIHVwZGF0ZXMgd2l0aCB0aGUgSVJRCgpU
aGlzIGNvbW1pdCB1c2VzIGV2ZW50X2xvY2sgdG8gc2VyaWFsaXplIE9TRCBzdGF0ZSB1cGRhdGVz
IGFuZCBjb21taXQKZmxhZ3MgYWNyb3NzIGF0b21pYyBmbHVzaCwgcGxhbmUvQ1JUQyBkaXNhYmxl
LCBhbmQgdGhlIENSVEMgSVJRIGhhbmRsZXIuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9k
cm0vbWVzb24vbWVzb25fY3J0Yy5jIGIvZHJpdmVycy9ncHUvZHJtL21lc29uL21lc29uX2NydGMu
Ywo+IGluZGV4IDU1ZWRiOGUyZTFhZjQuLmIyMTgxMTUxYWNkNjcgMTAwNjQ0Cj4gLS0tIGEvZHJp
dmVycy9ncHUvZHJtL21lc29uL21lc29uX2NydGMuYwo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9t
ZXNvbi9tZXNvbl9jcnRjLmMKPiBAQCAtMTcwLDEzICsxNzAsMTYgQEAgc3RhdGljIHZvaWQgbWVz
b25fZzEyYV9jcnRjX2F0b21pY19kaXNhYmxlKHN0cnVjdCBkcm1fY3J0YyAqY3J0YywKPiAgewo+
ICAJc3RydWN0IG1lc29uX2NydGMgKm1lc29uX2NydGMgPSB0b19tZXNvbl9jcnRjKGNydGMpOwo+
ICAJc3RydWN0IG1lc29uX2RybSAqcHJpdiA9IG1lc29uX2NydGMtPnByaXY7Cj4gKwl1bnNpZ25l
ZCBsb25nIGZsYWdzOwo+ICAKPiAgCURSTV9ERUJVR19EUklWRVIoIlxuIik7Cj4gIAo+ICAJZHJt
X2NydGNfdmJsYW5rX29mZihjcnRjKTsKPiAgCj4gKwlzcGluX2xvY2tfaXJxc2F2ZSgmcHJpdi0+
ZHJtLT5ldmVudF9sb2NrLCBmbGFncyk7Cj4gIAlwcml2LT52aXUub3NkWzBdLmVuYWJsZWQgPSBm
YWxzZTsKPiAgCXByaXYtPnZpdS5vc2RbMF0uY29tbWl0ID0gZmFsc2U7Cj4gKwlzcGluX3VubG9j
a19pcnFyZXN0b3JlKCZwcml2LT5kcm0tPmV2ZW50X2xvY2ssIGZsYWdzKTsKPiAgCj4gIAlwcml2
LT52aXUudmQxX2VuYWJsZWQgPSBmYWxzZTsKPiAgCXByaXYtPnZpdS52ZDFfY29tbWl0ID0gZmFs
c2U7CgpbU2V2ZXJpdHk6IE1lZGl1bV0KU2hvdWxkIG1lc29uX2NydGNfYXRvbWljX2Rpc2FibGUo
KSBhbHNvIHRha2UgcHJpdi0+ZHJtLT5ldmVudF9sb2NrIHdoZW4KY2xlYXJpbmcgcHJpdi0+dml1
Lm9zZFswXS5lbmFibGVkIGFuZCBwcml2LT52aXUub3NkWzBdLmNvbW1pdD8KCmRyaXZlcnMvZ3B1
L2RybS9tZXNvbi9tZXNvbl9jcnRjLmM6bWVzb25fY3J0Y19hdG9taWNfZGlzYWJsZSgpIHsKICAg
IC4uLgoJZHJtX2NydGNfdmJsYW5rX29mZihjcnRjKTsKCglwcml2LT52aXUub3NkWzBdLmVuYWJs
ZWQgPSBmYWxzZTsKCXByaXYtPnZpdS5vc2RbMF0uY29tbWl0ID0gZmFsc2U7CiAgICAuLi4KCS8q
IERpc2FibGUgVlBQIFBvc3RibGVuZCAqLwoJd3JpdGVsX2JpdHNfcmVsYXhlZChWUFBfT1NEMV9Q
T1NUQkxFTkQgfCBWUFBfVkQxX1BPU1RCTEVORCB8CgkJCSAgICBWUFBfVkQxX1BSRUJMRU5EIHwg
VlBQX1BPU1RCTEVORF9FTkFCTEUsIDAsCgkJCSAgICBwcml2LT5pb19iYXNlICsgX1JFRyhWUFBf
TUlTQykpOwogICAgLi4uCn0KCmRybV9jcnRjX3ZibGFua19vZmYoKSBkb2VzIG5vdCBkaXNhYmxl
IGhhcmR3YXJlIHZzeW5jIHdoZW4gdnN5bmNfZm9yY2VkIGlzCnNldCAoZS5nLiBvbiBHWE0gd2l0
aCBBRkJDRCBhY3RpdmUpIGFuZCBkb2VzIG5vdCB3YWl0IGZvciBhbiBpbi1mbGlnaHQKbWVzb25f
Y3J0Y19pcnEoKSB0byBjb21wbGV0ZS4gIFdpdGhvdXQgZXZlbnRfbG9jaywKbWVzb25fY3J0Y19h
dG9taWNfZGlzYWJsZSgpIGNhbiBydW4gY29uY3VycmVudGx5IHdpdGggbWVzb25fY3J0Y19pcnEo
KSBvbgpub24tRzEyQSBTb0NzOgoKQ1BVMCAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIENQ
VTEKbWVzb25fY3J0Y19pcnEoKSAgICAgICAgICAgICAgICAgIG1lc29uX2NydGNfYXRvbWljX2Rp
c2FibGUoKQogIHNwaW5fbG9ja19pcnFzYXZlKCZldmVudF9sb2NrKQogIGlmIChvc2RbMF0uZW5h
YmxlZCAmJgogICAgICBvc2RbMF0uY29tbWl0KQogICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBvc2RbMF0uZW5hYmxlZCA9IGZhbHNlOwogICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICBvc2RbMF0uY29tbWl0ID0gZmFsc2U7CiAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIHdyaXRlbF9iaXRzX3JlbGF4ZWQoLi4uLCAwLAogICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIC4uLiArIF9SRUcoVlBQX01J
U0MpKQogICAgbWVzb25fY3J0Y19lbmFibGVfb3NkMSgpCiAgICAgIHdyaXRlbF9iaXRzX3JlbGF4
ZWQoCiAgICAgICAgVlBQX09TRDFfUE9TVEJMRU5ELCAuLi4sCiAgICAgICAgLi4uICsgX1JFRyhW
UFBfTUlTQykpICAgICA8LS0gcmUtZW5hYmxlcyBPU0QxIC8gcmFjZXMgb24gVlBQX01JU0MKICAg
IGFmYmNkLm9wcy0+ZW5hYmxlKCkKICBzcGluX3VubG9ja19pcnFyZXN0b3JlKCZldmVudF9sb2Nr
KQoKVGhpcyBjYW4gY29ycnVwdCB0aGUgcmVhZC1tb2RpZnktd3JpdGUgb24gVlBQX01JU0Mgb3Ig
bGVhdmUgT1NEMSBhbmQgQUZCQ0QKZW5hYmxlZCBhZnRlciBDUlRDIGRpc2FibGUuCgotLSAKU2Fz
aGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMTMw
LW1lc29uLWcxMmEtb3NkMi12MS0wLWFhOTgyMzAwYzIwZUBiYXlsaWJyZS5jb20/cGFydD03Cgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxv
Z2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
