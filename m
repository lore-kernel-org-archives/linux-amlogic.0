Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C734606A32D
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 11:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q6qAB7Lt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUWyh2AJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b5tICoWoyYD04q3bHaYOFEe6p5uzUSWuMgdrBctp+MA=; b=q6qAB7LtMV21S1uzX6bkTKJRHu
	DoBubeZAtaNppc0c2c63cREvu0UpTo/h2y8imQdMTr8xWgDKW4WHyK5fR2KzOsykweNf1E4sNgJY0
	Ek5ZRX9gtt6lOaLHpT/tmp7mZ83+wUikMV3FA0T8JricWMQSimMxlX2z4ANLTyCTd0QlXJovov+Us
	Sl8Rre/MlMw/1oeUtiyAi0KqlOZ/wXNdXUiLJlY80uVJHZRejiTDkkGOnMmlWj6J/Oek5Riz9UNgl
	6jwtF3gvuOBWdhq4KOLg7aeHGlO79MhmO3HLqGcT3hJ/IjkhXb0NCzC1AW+/0G01i2NvFjTsJi9Pf
	rkaImD8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchuM-00000004ltC-0L9u;
	Sun, 13 Dec 2026 11:38:26 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchuL-00000004lsv-0nqE;
	Sun, 13 Dec 2026 11:38:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 78C0060116;
	Sun, 13 Dec 2026 11:38:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B11631F00936;
	Sun, 13 Dec 2026 11:38:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161904;
	bh=cgMSw6Q6IWCw7G2unX3gDCDuHJx8ZVAziG8tfsLwtKU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UUWyh2AJQZMUY0X/FtuGG6nxtyiCmzRQuNKGv0Mqpjk7n8GZSu+QSA0awQvBKogoh
	 X5ClUIw2JwjbT585OqlPdq0nxdm7lvFRAf8XQ7ihcxegUYQ3cpJSSHWOsLxWQ0IpNC
	 IJ4Jba9b+mGiIPNbL98lwjE5ROz2rFaD779Z4xyBmvMajcAiOGkpjVrNoGb1768C+f
	 5f/05oOi/Yp2oJcJh+PFI7zLXgV+fyk57nKlKcIyBMbYKJUTybRsDl9XU8GnN1Soow
	 /8tD79530CVukvn/VqyK1QA+zomWhZSpPjRMkUIY1sNsZJGyygS7sI6BqBEOLGbgU2
	 XLs+uobpPZFhw==
Message-ID: <sashiko-outbox-266720@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 05/10] arm64: dts: amlogic: t7: add the USB
 controllers
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261213112510.961141-6-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
 <20261213112510.961141-6-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 11:38:23 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gYXJtNjQ6IGR0czogYW1s
b2dpYzogdDc6IFVTQjIgUEhZIHJlaW5pdCBicm9rZW4gb24KICB4aGNpX3BsYXRfcmVzdW1lKCkK
LS0KCmNvbW1pdCAzZDViYWY2YTY3NTZjZGMxOGEwNGFiMzg3MmFkMDI1ZTkyMDRmNjRlCkF1dGhv
cjogTHVjYXMgVGFudXJlIDx0YW51cmVAbGludXguY29tPgoKYXJtNjQ6IGR0czogYW1sb2dpYzog
dDc6IGFkZCB0aGUgVVNCIGNvbnRyb2xsZXJzCgpUaGlzIGNvbW1pdCBhZGRzIHRoZSB0d28gVVNC
IGNvbnRyb2xsZXIgbm9kZXMgYW5kIHRoZWlyIFVTQiAyIFBIWSBub2RlcyB0bwp0aGUgQW1sb2dp
YyBUNyBkZXZpY2V0cmVlLgoKPiBkaWZmIC0tZ2l0IGEvYXJjaC9hcm02NC9ib290L2R0cy9hbWxv
Z2ljL2FtbG9naWMtdDcuZHRzaSBiL2FyY2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9hbWxvZ2lj
LXQ3LmR0c2kKPiBpbmRleCBhYWNkZDBkYjFjYTIwLi41ZTgyZTczNmRiNWMzIDEwMDY0NAo+IC0t
LSBhL2FyY2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9hbWxvZ2ljLXQ3LmR0c2kKPiArKysgYi9h
cmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvYW1sb2dpYy10Ny5kdHNpCj4gQEAgLTI0Nyw2ICsy
NDcsMzIgQEAgc29jIHsKPiAgCQkjc2l6ZS1jZWxscyA9IDwyPjsKPiAgCQlyYW5nZXM7Cj4gIAo+
ICsJCXVzYjE6IHVzYkBmZGQwMDAwMCB7Cj4gKwkJCWNvbXBhdGlibGUgPSAiYW1sb2dpYyx0Ny11
c2IiOwo+ICsJCQlyZWcgPSA8MHgwIDB4ZmRkMDAwMDAgMHgwIDB4ODAwMD47Cj4gKwkJCWNsb2Nr
cyA9IDwmY2xrY19wZXJpcGhzIENMS0lEX1NZU19VU0I+Owo+ICsJCQlpbnRlcnJ1cHRzID0gPEdJ
Q19TUEkgMTMxIElSUV9UWVBFX0xFVkVMX0hJR0g+Owo+ICsJCQlwb3dlci1kb21haW5zID0gPCZw
d3JjIFBXUkNfVDdfVVNCX0NPTUJfSUQ+Owo+ICsJCQlyZXNldHMgPSA8JnJlc2V0IFJFU0VUX1VT
Qj4sIDwmcmVzZXQgUkVTRVRfVTJEUkQ+Owo+ICsJCQlwaHlzID0gPCZ1c2IyX3BoeTE+Owo+ICsJ
CQlwaHktbmFtZXMgPSAidXNiMi1waHkiOwo+ICsJCQl1c2IyLWxwbS1kaXNhYmxlOwo+ICsJCQlz
dGF0dXMgPSAiZGlzYWJsZWQiOwo+ICsJCX07Cj4gKwo+ICsJCXVzYjA6IHVzYkBmZGUwMDAwMCB7
Cj4gKwkJCWNvbXBhdGlibGUgPSAiYW1sb2dpYyx0Ny11c2IiOwo+ICsJCQlyZWcgPSA8MHgwIDB4
ZmRlMDAwMDAgMHgwIDB4ODAwMD47Cj4gKwkJCWNsb2NrcyA9IDwmY2xrY19wZXJpcGhzIENMS0lE
X1NZU19VU0I+Owo+ICsJCQlpbnRlcnJ1cHRzID0gPEdJQ19TUEkgMTMwIElSUV9UWVBFX0xFVkVM
X0hJR0g+Owo+ICsJCQlwb3dlci1kb21haW5zID0gPCZwd3JjIFBXUkNfVDdfVVNCX0NPTUJfSUQ+
Owo+ICsJCQlyZXNldHMgPSA8JnJlc2V0IFJFU0VUX1VTQj4sIDwmcmVzZXQgUkVTRVRfVTNEUkQ+
Owo+ICsJCQlwaHlzID0gPCZ1c2IyX3BoeTA+Owo+ICsJCQlwaHktbmFtZXMgPSAidXNiMi1waHki
Owo+ICsJCQl1c2IyLWxwbS1kaXNhYmxlOwo+ICsJCQlzdGF0dXMgPSAiZGlzYWJsZWQiOwo+ICsJ
CX07CgpbU2V2ZXJpdHk6IE1lZGl1bV0KRG9lcyBzeXN0ZW0gc3VzcGVuZCBhbmQgcmVzdW1lIGxl
YXZlIHVzYjJfcGh5MCBhbmQgdXNiMl9waHkxIHVuaW5pdGlhbGl6ZWQKd2hlbiB4aGNpX3BsYXRf
cmVzdW1lKCkgcmVzdGFydHMgdGhlIGNvbnRyb2xsZXJzPwoKT24gc3lzdGVtIHN1c3BlbmQsIHRo
ZSBjaGlsZCByb290IGh1YiBzdXNwZW5kcyBmaXJzdCB2aWEgaGNkX2J1c19zdXNwZW5kKCkgLT4K
dXNiX3BoeV9yb290aHViX2V4aXQoKSAtPiBwaHlfbWVzb25fZzEyYV91c2IyX2V4aXQoKSwgcHVs
c2luZyByZXNldCBhbmQKZGlzYWJsaW5nIHRoZSB4dGFsIGNsb2NrIGJlZm9yZSBnZW5wZCBwb3dl
cnMgb2ZmIFBXUkNfVDdfVVNCX0NPTUJfSUQuCgpPbiByZXN1bWUsIHRoZSBwYXJlbnQgcGxhdGZv
cm0gZGV2aWNlIHJ1bnMgYmVmb3JlIGl0cyBjaGlsZCByb290IGh1Yi4gIFNpbmNlCnhoY2lfcGxh
dF9hbWxvZ2ljX3Q3IHNldHMgWEhDSV9SRVNFVF9PTl9SRVNVTUUgd2l0aG91dCBhIHJlc3VtZV9x
dWlyaywKeGhjaV9wbGF0X3Jlc3VtZSgpIC0+IHhoY2lfcmVzdW1lKCkgcmVzZXRzIGFuZCBzdGFy
dHMgeEhDSSB3aGlsZSB0aGUgVVNCMiBQSFkKaXMgc3RpbGwgZXhpdGVkIGFuZCBjbG9jay1kaXNh
YmxlZC4KCkFzIG5vdGVkIGluIGNvbW1pdCAicGh5OiBhbWxvZ2ljOiBwaHktbWVzb24tZzEyYS11
c2IyOiBhZGQgVDcgc3VwcG9ydCIsCnN0YXJ0aW5nIHhIQ0kgd2l0aG91dCByZWluaXRpYWxpemlu
ZyB0aGUgVDcgUEhZIGNhbiBtYWtlIHhoY2lfc3RhcnQoKSB0aW1lCm91dC4gIEV2ZW4gaWYgaXQg
ZG9lcyBub3QsIGhjZF9idXNfcmVzdW1lKCkgLT4gcGh5X21lc29uX2cxMmFfdXNiMl9pbml0KCkK
dGhlbiByZXNldHMgdGhlIFBIWSB3aGlsZSB4SENJIGlzIGFscmVhZHkgcnVubmluZy4KCkluIGFk
ZGl0aW9uLCBUN19VU0JfQ09NQiBpbiBkcml2ZXJzL3BtZG9tYWluL2FtbG9naWMvbWVzb24tc2Vj
dXJlLXB3cmMuYwpvbWl0cyBHRU5QRF9GTEFHX0FDVElWRV9XQUtFVVAsIHNvIGVuYWJsaW5nIHdh
a2V1cCBvciBydW50aW1lIFBNIHN0aWxsIHBvd2VycwpvZmYgdGhlIGRvbWFpbiB3aGlsZSB1c2Jf
cGh5X3Jvb3RodWJfcmVzdW1lKCkgb3IgaGNkX2J1c19yZXN1bWUoKSBza2lwcwp1c2JfcGh5X3Jv
b3RodWJfaW5pdCgpLCBsZWF2aW5nIHRoZSBQSFkgdW5pbml0aWFsaXplZCBhZnRlciBwb3dlciBs
b3NzLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRj
aHNldC8yMDI2MTIxMzExMjUxMC45NjExNDEtMS10YW51cmVAbGludXguY29tP3BhcnQ9NQoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dp
YyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
