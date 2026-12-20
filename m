Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1268D606A333
	for <linux-amlogic@archiver.kernel.org>; Sun, 20 Dec 2026 13:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FDVn2TfW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDtbB0Zg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ytTBZS+t8uXc9SUNPrwrkkBtXCOFv5KcolOnf0zJV0E=; b=FDVn2TfWKAM3H13VToPyh+ksta
	3gjRwUj6DPKud3k3eUeG+hZuxypCCCos3021myFoQpzaqgQpwPp1MyoITz2wh4QBAuwTP9Hlmsn+h
	NWgEP1DuOhuhyYeH58d5X77EKm1YQBQXqMh7qRCXP6Uz4872NgdJeRr1qLBCmT+HTZ5Lhf69QUYuO
	dtqMG0t538tKoR0Kut3qicmknzuLPpW3Fn7s2RXzeenkpRfDqCMKza/gx5o03IIzWCT9GF4+hytIX
	YwFFvoMwDowa6AeSlhKUyqp6nV86zstKvdTPinc5Vbg5cysA5x/AvDAJBBnqrXT0NIJ4uOnEBrqzU
	NABwVZXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGvY-00000006Eql-1R0j;
	Sun, 20 Dec 2026 13:26:16 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGvW-00000006Eo3-2yi8;
	Sun, 20 Dec 2026 13:26:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3E348612B8;
	Sun, 20 Dec 2026 13:26:13 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797773172;
	b=HnM0fqgEiZx79BPDiirEUTMx+45fLbktgFXUqVSzVlI+x9I5y31t2BTH6sDYjawoyqsu
	 9aLwT7zw+71M8JV2xF8TSRz/olulonBdEGFk+8Kj00kcFgpngObnQmC2lp02VUh7wqSAh
	 JPGUq5x4FJMJLH6OqWtZw9jlfS4c+QoleJ3QTVw3JvhqcoB674M70Z8rBRP0M5TGRK6YF
	 hMt1j/CuwAJp5TF3+EjJqxIwwbFJiK84T0I2urJzhS6n1lDwcM7B0E6CvW93IU+zHJZlO
	 ZCr4w9iuE7fPney614BTajB+tDJWzaGLwTfsvlwNEXbZW6aO0hvuzVt22BBD8MuL1sw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797773172;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=M6YIL2BIYMn/JA9psMjii7jj/RRcETMShMY3Nkm8VPw=;
	b=UOWnL4Ukn1Hfj1QOYo0UR2JheTUgYl7Ad5NPxsTEPccsCcq9z8HETevfD4RnMoCis4DQ
	 rIjdMZZEM4UFDUWgMXVmF+I73Abdqy6TGxlSkDrrXyKYNIe0WK7b34TBDd5fdIPPRIcil
	 9OjbACtifk4sr4/eLv6hMCv+yr3PYBDLGPGM7OfEJgV2bhu2AltDjp0zszV3cYyBhYk4r
	 ph4XTUjTn6sKGtQXkRrrkaKJPqXF4WaSISuJZWwkDJz7es3grdWHrXCPNValSGI3Vn1Dv
	 oqLDmLGw+w5uEBCipdlgIAzSTzQuUaGGFZj8C+oaXoeYziCIU4tEc+ebRo0pRSlxELA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 47F1A1F000DB;
	Sun, 20 Dec 2026 13:26:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797773172;
	bh=M6YIL2BIYMn/JA9psMjii7jj/RRcETMShMY3Nkm8VPw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hDtbB0ZgdGlIA1QlTIKBGwnBoUsrgw3GOSMtFFTFO4WYDQZz0sMf+3LVI4O0TKRV3
	 5QJyi9a/Jpx+w18XXsazbb45otLIHvRkCrgwClfMFon86qUsLjDHG8P0e9DOPdynHZ
	 IJQi+xzz29B96MLYNlvHAr5srcJZRDvDPx8NbqbOng8P7lR2IqHrgvD3Mu7CIAo65r
	 FRF7iP/SJ6hJSGwmkDQy1sOEzqGSOb82eNLEnKdGxjmcBADuWQTfllRiRnx85oroIv
	 mv1MRYl4bcxdlog4Q1D/0udhW1PnveeuCLVNN7v4PCYbr2rYrxMSApFirsV38Evwxg
	 c4ztC/I2wu60Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C898F55CD3;
	Sun, 20 Dec 2026 13:26:11 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 13:26:10 +0000
Subject: [PATCH 2/2] phy: amlogic: phy-meson-g12a-usb2: Add SC2 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261220-sc2-phy-v1-2-302c33ba949c@gmail.com>
References: <20261220-sc2-phy-v1-0-302c33ba949c@gmail.com>
In-Reply-To: <20261220-sc2-phy-v1-0-302c33ba949c@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773170; l=3187;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=BdVKYCmbGkadElxvZk1yTAvd3SjpAus/SI4hoYo80Mo=;
 b=9jg/2u6LMjnW4Fwn+k82itqeqP7fxovi2DfeZN9pKXIKNH0lG9Bw8UdzfFeknCNW/Wl6CEEPG
 tRg+hQwDhl1APnsERRQAmzOMwT+KqVSXOQGgu6BBtlnR3sv5O6W4kVK
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Reply-To: msingh2127@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogTWF5YW5rIFJhdXQgPG1zaW5naDIxMjdAZ21haWwuY29tPgoKVGhlIEFtbG9naWMgU0My
IChTOTA1WDQpIFVTQjIgUEhZIG5lZWRzIHRoZSBQTEwgRENPIGNsb2NrIHNlbGVjdCBiaXQKc2V0
IGluIFIxOCwgYXMgb24gQTEgYW5kIFM0LiBBbWxvZ2ljJ3MgU0MyIGRldmljZSB0cmVlIHNwZWNp
ZmllcwoweGFjNWY2OWU1IGZvciBSMTgsIGVkZ2UtZHJpdmUgdHJpbSAzIGluIFIyMCBhbmQgMHg3
ODAwMCBpbiBSMTMuClVzZSB0aGUgRzEyQSB0dW5pbmcgcGF0aCB3aXRoIHRoZSBhZGRpdGlvbmFs
IERDTyBiaXQgcmF0aGVyIHRoYW4gdGhlClM0IGVkZ2UtZHJpdmUgdHJpbSBhbmQgZGlzY29ubmVj
dCB0aHJlc2hvbGQuCgpLZWVwIHRoZSBHMTJBIFI0IGNhbGlicmF0aW9uIHNldHRpbmcgKDB4MDgw
ZjBmMGYpIHVzZWQgZHVyaW5nIFVTQgpwZXJpcGhlcmFsIHRlc3RpbmcuIFRoZSB2ZW5kb3IgRFQg
bGlzdHMgMHgwODAwMGZmZiBmb3IgcGxsLXNldHRpbmctNTsKdGhlIHR3byB2YWx1ZXMgYXJlIG5v
dCBpZGVudGljYWwuCgpFeHRlbmQgdGhlIFM0IHN1cHBvcnQgYWRkZWQgYnkgQ2hyaXN0aWFuIFN0
ZWZhbiBLw7Z2w6lyLURyYXhsLgoKTGluazogaHR0cHM6Ly9uZXN0LW9wZW4tc291cmNlLmdvb2ds
ZXNvdXJjZS5jb20vbWFuaWZlc3RfcmVwb3Mva2VybmVsLysvMzgyNjk0NGE5MTYwYjZlOWI4Y2M4
ODNkOTY5NmJjNTE2ZjRjZjAxOS9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvbWVzb24tc2My
LmR0c2kjNzA0ClNpZ25lZC1vZmYtYnk6IE1heWFuayBSYXV0IDxtc2luZ2gyMTI3QGdtYWlsLmNv
bT4KLS0tCiBkcml2ZXJzL3BoeS9hbWxvZ2ljL3BoeS1tZXNvbi1nMTJhLXVzYjIuYyB8IDE1ICsr
KysrKysrKysrLS0tLQogMSBmaWxlIGNoYW5nZWQsIDExIGluc2VydGlvbnMoKyksIDQgZGVsZXRp
b25zKC0pCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9waHkvYW1sb2dpYy9waHktbWVzb24tZzEyYS11
c2IyLmMgYi9kcml2ZXJzL3BoeS9hbWxvZ2ljL3BoeS1tZXNvbi1nMTJhLXVzYjIuYwppbmRleCA1
ZmU5ZDQ4NGQzNDkuLjM0OTg1OWMyY2JjZSAxMDA2NDQKLS0tIGEvZHJpdmVycy9waHkvYW1sb2dp
Yy9waHktbWVzb24tZzEyYS11c2IyLmMKKysrIGIvZHJpdmVycy9waHkvYW1sb2dpYy9waHktbWVz
b24tZzEyYS11c2IyLmMKQEAgLTE1MSw2ICsxNTEsNyBAQCBlbnVtIG1lc29uX3NvY19pZCB7CiAJ
TUVTT05fU09DX0cxMkEgID0gMCwKIAlNRVNPTl9TT0NfQTEsCiAJTUVTT05fU09DX1M0LAorCU1F
U09OX1NPQ19TQzIsCiB9OwogCiBzdHJ1Y3QgcGh5X21lc29uX2cxMmFfdXNiMl9wcml2IHsKQEAg
LTIyMiw5ICsyMjMsMTEgQEAgc3RhdGljIGludCBwaHlfbWVzb25fZzEyYV91c2IyX2luaXQoc3Ry
dWN0IHBoeSAqcGh5KQogCS8qCiAJICogVGhlIFM0IHNoYXJlcyB0aGUgQTEncyBNUExMIHByb2dy
YW1taW5nOiBpdHMgc3RvY2sgInBsbC1zZXR0aW5nLTMiCiAJICogKDB4YWM1ZjY5ZTUpIGlzIHRo
ZSBHMTJBIFIxOCB2YWx1ZSB3aXRoIE1QTExfRENPX0NMS19TRUwgKGJpdCAxMykKLQkgKiBzZXQs
IHdoaWNoIGlzIGV4YWN0bHkgd2hhdCB0aGUgQTEgcGF0aCBhZGRzIGhlcmUuCisJICogc2V0LCB3
aGljaCBpcyBleGFjdGx5IHdoYXQgdGhlIEExIHBhdGggYWRkcyBoZXJlLiBUaGUgU0MyIHVzZXMg
dGhlCisJICogc2FtZSB2YWx1ZS4KIAkgKi8KLQlpZiAocHJpdi0+c29jX2lkID09IE1FU09OX1NP
Q19BMSB8fCBwcml2LT5zb2NfaWQgPT0gTUVTT05fU09DX1M0KQorCWlmIChwcml2LT5zb2NfaWQg
PT0gTUVTT05fU09DX0ExIHx8IHByaXYtPnNvY19pZCA9PSBNRVNPTl9TT0NfUzQgfHwKKwkgICAg
cHJpdi0+c29jX2lkID09IE1FU09OX1NPQ19TQzIpCiAJCXZhbHVlIHw9IFBIWV9DVFJMX1IxOF9N
UExMX0RDT19DTEtfU0VMOwogCiAJcmVnbWFwX3dyaXRlKHByaXYtPnJlZ21hcCwgUEhZX0NUUkxf
UjE4LCB2YWx1ZSk7CkBAIC0yNTUsNyArMjU4LDcgQEAgc3RhdGljIGludCBwaHlfbWVzb25fZzEy
YV91c2IyX2luaXQoc3RydWN0IHBoeSAqcGh5KQogCQl2YWx1ZSB8PSBGSUVMRF9QUkVQKFBIWV9D
VFJMX1IyMF9VU0IyX0VER0VfRFJWX1RSSU1fMV8wLCAzKTsKIAlyZWdtYXBfd3JpdGUocHJpdi0+
cmVnbWFwLCBQSFlfQ1RSTF9SMjAsIHZhbHVlKTsKIAotCWlmIChwcml2LT5zb2NfaWQgPT0gTUVT
T05fU09DX0cxMkEpCisJaWYgKHByaXYtPnNvY19pZCA9PSBNRVNPTl9TT0NfRzEyQSB8fCBwcml2
LT5zb2NfaWQgPT0gTUVTT05fU09DX1NDMikKIAkJcmVnbWFwX3dyaXRlKHByaXYtPnJlZ21hcCwg
UEhZX0NUUkxfUjQsCiAJCQkgICAgIEZJRUxEX1BSRVAoUEhZX0NUUkxfUjRfQ0FMSUJfQ09ERV83
XzAsIDB4ZikgfAogCQkJICAgICBGSUVMRF9QUkVQKFBIWV9DVFJMX1I0X0NBTElCX0NPREVfMTVf
OCwgMHhmKSB8CkBAIC0yOTYsNyArMjk5LDcgQEAgc3RhdGljIGludCBwaHlfbWVzb25fZzEyYV91
c2IyX2luaXQoc3RydWN0IHBoeSAqcGh5KQogCQl2YWx1ZSB8PSBGSUVMRF9QUkVQKFBIWV9DVFJM
X1IzX0hTRElDX1JFRiwgMSk7CiAJcmVnbWFwX3dyaXRlKHByaXYtPnJlZ21hcCwgUEhZX0NUUkxf
UjMsIHZhbHVlKTsKIAotCWlmIChwcml2LT5zb2NfaWQgPT0gTUVTT05fU09DX0cxMkEpIHsKKwlp
ZiAocHJpdi0+c29jX2lkID09IE1FU09OX1NPQ19HMTJBIHx8IHByaXYtPnNvY19pZCA9PSBNRVNP
Tl9TT0NfU0MyKSB7CiAJCS8qIEFuYWxvZyBTZXR0aW5ncyAqLwogCQlyZWdtYXBfd3JpdGUocHJp
di0+cmVnbWFwLCBQSFlfQ1RSTF9SMTQsIDApOwogCQlyZWdtYXBfd3JpdGUocHJpdi0+cmVnbWFw
LCBQSFlfQ1RSTF9SMTMsCkBAIC0zOTEsNiArMzk0LDEwIEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3Qg
b2ZfZGV2aWNlX2lkIHBoeV9tZXNvbl9nMTJhX3VzYjJfb2ZfbWF0Y2hbXSA9IHsKIAkJLmNvbXBh
dGlibGUgPSAiYW1sb2dpYyxzNC11c2IyLXBoeSIsCiAJCS5kYXRhID0gKHZvaWQgKilNRVNPTl9T
T0NfUzQsCiAJfSwKKwl7CisJCS5jb21wYXRpYmxlID0gImFtbG9naWMsc2MyLXVzYjItcGh5IiwK
KwkJLmRhdGEgPSAodm9pZCAqKU1FU09OX1NPQ19TQzIsCisJfSwKIAl7IC8qIFNlbnRpbmVsICov
IH0KIH07CiBNT0RVTEVfREVWSUNFX1RBQkxFKG9mLCBwaHlfbWVzb25fZzEyYV91c2IyX29mX21h
dGNoKTsKCi0tIAoyLjQzLjAKCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0
cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtYW1sb2dpYwo=
