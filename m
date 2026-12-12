Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA9AD606A327
	for <linux-amlogic@archiver.kernel.org>; Sat, 12 Dec 2026 21:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vfCqRDzP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JzX52wc3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=py8QWovZgl3i3X8Ay64cOAiQJRHyC7oCEjsfd0i1TUY=; b=vfCqRDzP0LdJsbQNwI4nd8VSJ4
	73halJ6csSMpnV1vcEvqB6TFq8PEq8C4arFZW1PGS7AIWwbZul93Bir5roxoZAVjSxPp2q8xLMpaT
	Rcje1xST27n+jxgGx8CcavF0E1H0AK/Oeuejger2vS81qIamJLYLNoQO7Zs9kjFhkOGwk9NkL8R0O
	6PdpAUweH+bt9hMh/OfYGm/Nn3X6W8OkauURtgAvZNOK9dkZcTUKRUvo8YbkqY4zNsMgZjzmwLsv3
	JG5slApakrj+cfMJWDXEEZNGlGBdUGOGDnAaVHWtmDH2EdadAuzGUZl9r8O8Hv0vVNxSmfu1iLAGL
	A3wjSnSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcUDU-00000003e7Q-08iK;
	Sat, 12 Dec 2026 21:01:16 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcUDS-00000003e7K-1xOb
	for linux-amlogic@lists.infradead.org;
	Sat, 12 Dec 2026 21:01:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AB63961413;
	Sat, 12 Dec 2026 21:01:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1315A1F01562;
	Sat, 12 Dec 2026 21:01:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797109273;
	bh=IOdkKiH1MqwDQ0sBpi5l8hkO2ha2UXVFBXrfwCiM0bY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JzX52wc309BBFwQqE5oW3r7RlJWe0EAf2kYwHAhLs4PTv5IM8TJP5O69yKvIiDfRX
	 UMFQNfKUbCnAlgY04ikeoxeLp63b4MEu4uRZY6hFaaw9rVRNtDJBJFbM5uu01tlOQe
	 U0Uj3uIOKYP78w9mJriq2/d9qxxLNcyU5/mj1mCBYW3ohX3JePaEWjHTOojWxbI4S3
	 0AnGb+MnhClwqoVAAShg3O5RCqJOvYFvSHt0i9pZ3LMuKSYN976WEfieHsKi5H2E2S
	 jj9CSrDwiR64VczzJo47nNlAT1jRFPswNrY3sFfTzIBOAX7sZvRNB7ZwYIMLImO7cV
	 mxqZOVLdYVRdw==
Message-ID: <sashiko-outbox-266013@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC/RFT v2 15/18] arm64: dts: amlogic: g12: add VPU
 clocks
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261212-aml_pll_clock-v2-15-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-15-e23b60e8a3d8@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 21:01:12 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIGFybTY0OiBkdHM6IGFtbG9n
aWM6IGcxMjogcmVhZC1vbmx5IHZpZF9wbGxfZGl2IGJyZWFrcyBIRE1JCiAgY2xvY2sgc2V0dXAK
LS0KCmNvbW1pdCBkY2M5NGNkMGY4ODFjMGM5MjBmNjk4ZWViZTI2MDI3ZTFhMzYzY2IxCkF1dGhv
cjogUm9uYWxkIENsYXZlYXUgPGxpbnV4LWtlcm5lbC1kZXZAYWxpZWwuZnI+Cgphcm02NDogZHRz
OiBhbWxvZ2ljOiBnMTI6IGFkZCBWUFUgY2xvY2tzCgpUaGlzIGNvbW1pdCBhZGRzIHRoZSBWUFUg
dmlkZW8gY2xvY2sgcHJvcGVydGllcyB0byB0aGUgdnB1IG5vZGUgaW4KbWVzb24tZzEyLWNvbW1v
bi5kdHNpIHNvIHRoZSBtZXNvbiBEUk0gZHJpdmVyIGNhbiBjb25maWd1cmUgdGhlIHZpZGVvIGNs
b2NrCnRyZWUgdGhyb3VnaCB0aGUgY29tbW9uIGNsb2NrIGZyYW1ld29yayBvbiBHMTJBLCBHMTJC
LCBhbmQgU00xLgoKPiBkaWZmIC0tZ2l0IGEvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL21l
c29uLWcxMi1jb21tb24uZHRzaSBiL2FyY2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9tZXNvbi1n
MTItY29tbW9uLmR0c2kKPiBpbmRleCAzMTM1NTY2ZGY4ODAzLi44NzJiMmE0MzAzNjE1IDEwMDY0
NAo+IC0tLSBhL2FyY2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9tZXNvbi1nMTItY29tbW9uLmR0
c2kKPiArKysgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvbWVzb24tZzEyLWNvbW1vbi5k
dHNpCj4gQEAgLTIxNzIsNiArMjE3MiwyNiBAQCB2cHU6IHZwdUBmZjkwMDAwMCB7Cj4gIAkJCXJl
ZyA9IDwweDAgMHhmZjkwMDAwMCAweDAgMHgxMDAwMDA+LAo+ICAJCQkgICAgICA8MHgwIDB4ZmY2
M2MwMDAgMHgwIDB4MTAwMD47Cj4gIAkJCXJlZy1uYW1lcyA9ICJ2cHUiLCAiaGhpIjsKPiArCQkJ
Y2xvY2tzID0gPCZjbGtjIENMS0lEX1ZDTEtfU0VMPiwgPCZjbGtjIENMS0lEX1ZDTEtfRElWPiwK
PiArCQkJCSA8JmNsa2MgQ0xLSURfVkNMS19ESVYxPiwgPCZjbGtjIENMS0lEX1ZDTEtfRElWMj4s
Cj4gKwkJCQkgPCZjbGtjIENMS0lEX1ZDTEtfRElWND4sIDwmY2xrYyBDTEtJRF9WQ0xLX0RJVjY+
LAo+ICsJCQkJIDwmY2xrYyBDTEtJRF9WQ0xLX0RJVjEyPiwgPCZjbGtjIENMS0lEX1ZDTEsyX1NF
TD4sCj4gKwkJCQkgPCZjbGtjIENMS0lEX1ZDTEsyX0RJVj4sIDwmY2xrYyBDTEtJRF9WQ0xLMl9E
SVYxPiwKPiArCQkJCSA8JmNsa2MgQ0xLSURfQ1RTX0VOQ0lfU0VMPiwgPCZjbGtjIENMS0lEX0NU
U19FTkNQX1NFTD4sCj4gKwkJCQkgPCZjbGtjIENMS0lEX0NUU19WREFDX1NFTD4sIDwmY2xrYyBD
TEtJRF9IRE1JX1RYX1NFTD4sCj4gKwkJCQkgPCZjbGtjIENMS0lEX0NUU19FTkNJPiwgPCZjbGtj
IENMS0lEX0NUU19FTkNQPiwKPiArCQkJCSA8JmNsa2MgQ0xLSURfQ1RTX1ZEQUM+LCA8JmNsa2Mg
Q0xLSURfSERNSV9UWD4sCj4gKwkJCQkgPCZjbGtjIENMS0lEX0hETUlfUExMX0RDTz4sIDwmY2xr
YyBDTEtJRF9IRE1JX1BMTF9PRD4sCj4gKwkJCQkgPCZjbGtjIENMS0lEX0hETUlfUExMX09EMj4s
IDwmY2xrYyBDTEtJRF9IRE1JX1BMTD4sCj4gKwkJCQkgPCZjbGtjIENMS0lEX1ZJRF9QTEw+LCA8
JmNsa2MgQ0xLSURfVklEX1BMTF9TRUw+LAo+ICsJCQkJIDwmY2xrYyBDTEtJRF9WSURfUExMX0RJ
Vj47CgpbU2V2ZXJpdHk6IEhpZ2hdCkRvZXMgd2lyaW5nIENMS0lEX1ZJRF9QTExfRElWIGJyZWFr
IEhETUkgbW9kZXNldCBvbiBHMTJBLCBHMTJCLCBhbmQgU00xIHdoaWxlCmcxMmFfdmlkX3BsbF9k
aXYgaXMgc3RpbGwgcmVhZC1vbmx5PwoKSW4gZHJpdmVycy9jbGsvbWVzb24vZzEyYS5jLCBnMTJh
X3ZpZF9wbGxfZGl2IHN0aWxsIHVzZXMKbWVzb25fdmlkX3BsbF9kaXZfcm9fb3BzLCBvbWl0cyB0
aGUgcHJlc2V0IGJpdGZpZWxkLCBhbmQgc2V0cwpDTEtfU0VUX1JBVEVfUEFSRU5ULiAgV2hlbiBt
ZXNvbl92aWRfcGxsX3NldCgpIGNhbGxzIGNsa19zZXRfcmF0ZSgpIG9uCnZpZF9wbGxfZGl2LCBj
bGtfY2FsY19uZXdfcmF0ZXMoKSBwYXNzZXMgdGhlIGRpdmlkZWQgcmF0ZSB0byBnMTJhX2hkbWlf
cGxsLgoKU2luY2UgZzEyYV9oZG1pX3BsbCBub3cgdXNlcyB3cml0YWJsZSBjbGtfcmVnbWFwX2Rp
dmlkZXJfb3BzLCB0aGF0IGxlYXZlcwpISElfVklEX1BMTF9DTEtfRElWIHVucHJvZ3JhbW1lZCBh
bmQgc2lsZW50bHkgb3ZlcndyaXRlcyB0aGUgSERNSSBQTEwgT0QzCmRpdmlkZXIgaW4gSEhJX0hE
TUlfUExMX0NOVEwwIHdoaWxlIHJldHVybmluZyAwLgoKVXBkYXRpbmcgZzEyYV92aWRfcGxsX2Rp
diB0byBhZGQgdGhlIHByZXNldCBiaXRmaWVsZCwgdXNlCm1lc29uX3ZpZF9wbGxfZGl2X29wcywg
YW5kIGRyb3AgQ0xLX1NFVF9SQVRFX1BBUkVOVCAoYXMgZG9uZSBmb3IKZ3hiYl92aWRfcGxsX2Rp
diBpbiBjb21taXQgImNsazogbWVzb246IGd4YmI6IGVuYWJsZSByYXRlIHNldHRpbmcgZm9yCnZp
ZF9wbGxfZGl2Iikgd291bGQgYXZvaWQgdGhpcy4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBo
dHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTItYW1sX3BsbF9jbG9jay12Mi0w
LWUyM2I2MGU4YTNkOEBhbGllbC5mcj9wYXJ0PTE1CgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1h
bWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
