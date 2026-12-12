Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C92AD606A31D
	for <linux-amlogic@archiver.kernel.org>; Sat, 12 Dec 2026 09:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MMzXX/t0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jf0J6uWy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QVKx17xXqMaU8mud4XwyfBM15GDYckzv+xYS0etGK/Q=; b=MMzXX/t0tA1DPRtGdO3xN36YXS
	Qw9qyR+dYYh4iHSUgInpV47cvWX3zX4k9P4j9RwXUSZstk0+SIZ7yi+tvL759sCEz0a8F3j0Du/hN
	YVM8g/1Mpzbi7+RkpCAXihg+82rXIgRey9YcaPnQ0mgYqibW/N6PNNZYHRs9Kx2rOqBq3DErwyshO
	qIV0/E76UHzDe+vtIPtc1wO4G7YBqcR4rbHH6Dug+bNJUd4UyczVtduMDvVN2UUQCEBwiSMesEgbG
	g3KVuncuaGt0l49YdTFGC+XZikCLBujoYLFb8yQtknZAFAJMymPhRbJ+HPlMK6hWUewnbuEXXmfwc
	/73kfxMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJqL-00000002o85-0BLH;
	Sat, 12 Dec 2026 09:56:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJqH-00000002o7z-3OS3
	for linux-amlogic@lists.infradead.org;
	Sat, 12 Dec 2026 09:56:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 33590419FA;
	Sat, 12 Dec 2026 09:56:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDF531F00936;
	Sat, 12 Dec 2026 09:56:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797069397;
	bh=c1go9aIFpR5tqBJSvEVDNrHXHJzGcbnnUBPqJY5OQts=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Jf0J6uWy8Hy89oUxrgrLFCmH7/dgle0N7ibQUTv91YxEVDX0jB/r4tCOA1im/73k0
	 Z80GVH9yB6g7Xt99/pmAF/u9JCmAnMzsvW3zJBF7OTZtj5G4MqeIeAVVH+bWGdEvpv
	 SFQ9lF8hoZXZs4C23eQhVutMXxvUm6lOLjlK+M1l1w+9TQ7Nir80JIgui+lZn1IL4m
	 MMPYD0XdoT/XotAegeMMIGAjzTKinwN9/sOO9x9mCtr+h3qIi9Uk7m6zD+sxBG7VXF
	 wrkDnRd59pY0vJK9PVdl713DwQXhJNS+qVltgcUztYMqKTrAyWiieyaNwvez+wcBGF
	 F46OjXaGHQhUA==
Message-ID: <sashiko-outbox-265336@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mmc: meson-mx-sdio: disable the IRQ before disabling
 the clocks
To: "Hao Jiang" <haojiang@stu.pku.edu.cn>
Cc: linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261212093209.2754935-1-haojiang@stu.pku.edu.cn>
References: <20261212093209.2754935-1-haojiang@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 09:56:35 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbW1jOiBtZXNvbl9teF9tbWNf
cmVtb3ZlKCkgcmUtcXVlcmllcyBwbGF0Zm9ybV9nZXRfaXJxKCkgaW5zdGVhZAogIG9mIGhvc3Qt
PmlycQotLQoKY29tbWl0IGU5NjY3N2I1MGJjM2JkM2EyZDNhZDJkOWFiN2U3OTY4NjZhZDNkOTAK
QXV0aG9yOiBIYW8gSmlhbmcgPGhhb2ppYW5nQHN0dS5wa3UuZWR1LmNuPgoKbW1jOiBtZXNvbi1t
eC1zZGlvOiBkaXNhYmxlIHRoZSBJUlEgYmVmb3JlIGRpc2FibGluZyB0aGUgY2xvY2tzCgpUaGlz
IHBhdGNoIGRpc2FibGVzIHRoZSBjb250cm9sbGVyIElSUSBiZWZvcmUgZGlzYWJsaW5nIGNmZ19k
aXZfY2xrIGFuZApkZXN0cm95aW5nIHRoZSBzbG90IGRldmljZSBpbiBib3RoIHRoZSBwcm9iZSBl
cnJvciBwYXRoIGFuZCByZW1vdmUoKS4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbW1jL2hvc3Qv
bWVzb24tbXgtc2Rpby5jIGIvZHJpdmVycy9tbWMvaG9zdC9tZXNvbi1teC1zZGlvLmMKPiBpbmRl
eCA1ZDQ4YzhlN2ZiZjlmLi5lMjMxMzQ4YjRhOWYzIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvbW1j
L2hvc3QvbWVzb24tbXgtc2Rpby5jCj4gKysrIGIvZHJpdmVycy9tbWMvaG9zdC9tZXNvbi1teC1z
ZGlvLmMKClsgLi4uIF0KCj4gQEAgLTczMiwxNCArNzM0LDE5IEBAIHN0YXRpYyB2b2lkIG1lc29u
X214X21tY19yZW1vdmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikKPiAgewo+ICAJc3Ry
dWN0IG1lc29uX214X21tY19ob3N0ICpob3N0ID0gcGxhdGZvcm1fZ2V0X2RydmRhdGEocGRldik7
Cj4gIAlzdHJ1Y3QgZGV2aWNlICpzbG90X2RldiA9IG1tY19kZXYoaG9zdC0+bW1jKTsKPiArCWlu
dCBpcnE7Cj4gIAo+ICAJdGltZXJfZGVsZXRlX3N5bmMoJmhvc3QtPmNtZF90aW1lb3V0KTsKPiAg
Cj4gIAltbWNfcmVtb3ZlX2hvc3QoaG9zdC0+bW1jKTsKPiAgCj4gLQlvZl9wbGF0Zm9ybV9kZXZp
Y2VfZGVzdHJveShzbG90X2RldiwgTlVMTCk7Cj4gKwlpcnEgPSBwbGF0Zm9ybV9nZXRfaXJxKHBk
ZXYsIDApOwo+ICsJaWYgKGlycSA+IDApCj4gKwkJZGlzYWJsZV9pcnEoaXJxKTsKPiAgCj4gIAlj
bGtfZGlzYWJsZV91bnByZXBhcmUoaG9zdC0+Y2ZnX2Rpdl9jbGspOwo+ICsKPiArCW9mX3BsYXRm
b3JtX2RldmljZV9kZXN0cm95KHNsb3RfZGV2LCBOVUxMKTsKPiAgfQoKW1NldmVyaXR5OiBMb3dd
CkNhbiBtZXNvbl9teF9tbWNfcmVtb3ZlKCkgdXNlIHRoZSBleGlzdGluZyBob3N0LT5pcnEgZmll
bGQgaW5zdGVhZCBvZgpyZS1xdWVyeWluZyBwbGF0Zm9ybV9nZXRfaXJxKCk/CgpwbGF0Zm9ybV9n
ZXRfaXJxKCkgcmUtcnVucyBEVCBsb29rdXAgdmlhIG9mX2lycV9nZXQoKSBhbmQgbG9ncyBlcnJv
cnMKd2l0aCB0aGUgcHJvYmUtb25seSBkZXZfZXJyX3Byb2JlKCkgaGVscGVyLiAgSWYgdGhlIGxv
b2t1cCBmYWlscyBkdXJpbmcKdGVhcmRvd24sIHN1Y2ggYXMgd2hlbiB0aGUgcGFyZW50IGlycWRv
bWFpbiBpcyBnb25lLCB0aGUgaXJxID4gMCBjaGVjawpzaWxlbnRseSBza2lwcyBkaXNhYmxlX2ly
cSgpIGFuZCByZS1leHBvc2VzIHRoZSB1c2UtYWZ0ZXItZnJlZS4KClNhdmluZyBpcnEgaW50byBo
b3N0LT5pcnEgaW4gbWVzb25fbXhfbW1jX3Byb2JlKCkgYXZvaWRzIHRoZSB0ZWFyZG93bgpsb29r
dXAgYW5kIGd1YXJhbnRlZXMgdGhlIHJlZ2lzdGVyZWQgSVJRIGlzIGRpc2FibGVkLgoKLS0gClNh
c2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIx
MjA5MzIwOS4yNzU0OTM1LTEtaGFvamlhbmdAc3R1LnBrdS5lZHUuY24/cGFydD0xCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1h
aWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
