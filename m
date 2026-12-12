Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDED6606A327
	for <linux-amlogic@archiver.kernel.org>; Sat, 12 Dec 2026 11:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cdoZWWub;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEmrar+c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=o/KEWG3CT7ug6vD2uCNoT/foa6Sqicg2QxG80IXbjIQ=; b=cdoZWWubFZNHp93cRu5oulK+AZ
	JiG59Pa4g4yRuxSZCAr8AARylHlYDmHOT4R2QGCRtAui4QDxY4IpX9L7sFjUBAZgWzr45S4DAoyxc
	ks+Eb3Svrl3UHk0VacH5GWb32RVQBJKbVhw5a+HECqTKK1kmHDhcD9Hbby+kEaIO1aSt5sJvbj3Zx
	zK1z0EFIUmJFLpVqnFenp8FnD3qyT0xA9ovGKY52sZzOI13hIzvMiaNykAIo1VxhHiDj8xeAzqh+D
	SHjrgQvnOg2uAvT7oOPqzyiA7GUEFIwmtyhmv1BNDo9jEWu3FA5coQ1Manap12rG5AAZT0zOTgcB7
	tTq4uw6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLB1-00000002wf8-1LSA;
	Sat, 12 Dec 2026 11:22:07 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLAz-00000002weE-312J;
	Sat, 12 Dec 2026 11:22:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BAEE560128;
	Sat, 12 Dec 2026 11:22:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09BB21F00936;
	Sat, 12 Dec 2026 11:22:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797074524;
	bh=IuukP5iTZYNyVra/JcQBAwYF6purnLZ9aZs4zrX6d54=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MEmrar+cpBacCWVDVwHiW+jAa1yYRzIgtEkJWKH3qDJgWxArnm42NkNcOjItqo0f9
	 I7185ZJw4sAyX1JhHfzywwUzvUYKH8K4SfAK/QUqCxowNtrShfk56wFch8HrB0ux62
	 JPXBqxO8ZhHleKRUJyjCgUvAd51geeLW4O7EPtnNgQo+r9vOgYcJ+sMhO0sBxfQKFx
	 sINY87bhqV1nv9vM6JP4Pdo0Vx5Y7WBWlbX6Zz35zUdpmid0eN1MdMDcMRn72D/Fhc
	 q0iS/89FeQKeMT6P3cnqP2dIIxCegLpmMZ/rQOcylfGb14eXJvE+FDkx647tD3YaZL
	 Lb3NVEb2UUUIw==
Message-ID: <sashiko-outbox-265475@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/9] arm64: dts: amlogic: t7: add the USB controllers
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261212103055.170862-6-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
 <20261212103055.170862-6-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 11:22:03 +0000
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
b2dpYzogdDcgVVNCIG5vZGVzIHVzZSBlZGdlLXJpc2luZyBpbnN0ZWFkIG9mCiAgbGV2ZWwtaGln
aCBJUlFzCi0tCgpjb21taXQgODZjOTM3ZjVmODAwZjIzMDA4ODI0OTk2ZGYyYTA2ZTEzNGQ4OGMx
NwpBdXRob3I6IEx1Y2FzIFRhbnVyZSA8dGFudXJlQGxpbnV4LmNvbT4KCmFybTY0OiBkdHM6IGFt
bG9naWM6IHQ3OiBhZGQgdGhlIFVTQiBjb250cm9sbGVycwoKVGhpcyBjb21taXQgYWRkcyB0aGUg
dXNiMCBhbmQgdXNiMSBjb250cm9sbGVyIG5vZGVzIGFuZCB0aGVpciBVU0IgMi4wClBIWSBub2Rl
cyB0byB0aGUgQW1sb2dpYyBUNyBkZXZpY2UgdHJlZS4KCj4gZGlmZiAtLWdpdCBhL2FyY2gvYXJt
NjQvYm9vdC9kdHMvYW1sb2dpYy9hbWxvZ2ljLXQ3LmR0c2kgYi9hcmNoL2FybTY0L2Jvb3QvZHRz
L2FtbG9naWMvYW1sb2dpYy10Ny5kdHNpCj4gaW5kZXggYWFjZGQwZGIxY2EyMC4uMjhjOThjZTEz
NTI2ZCAxMDA2NDQKPiAtLS0gYS9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvYW1sb2dpYy10
Ny5kdHNpCj4gKysrIGIvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL2FtbG9naWMtdDcuZHRz
aQo+IEBAIC0yNDcsNiArMjQ3LDMyIEBAIHNvYyB7Cj4gIAkJI3NpemUtY2VsbHMgPSA8Mj47Cj4g
IAkJcmFuZ2VzOwo+ICAKPiArCQl1c2IxOiB1c2JAZmRkMDAwMDAgewo+ICsJCQljb21wYXRpYmxl
ID0gImFtbG9naWMsdDctdXNiIjsKPiArCQkJcmVnID0gPDB4MCAweGZkZDAwMDAwIDB4MCAweDgw
MDA+Owo+ICsJCQljbG9ja3MgPSA8JmNsa2NfcGVyaXBocyBDTEtJRF9TWVNfVVNCPjsKPiArCQkJ
aW50ZXJydXB0cyA9IDxHSUNfU1BJIDEzMSBJUlFfVFlQRV9FREdFX1JJU0lORz47Cj4gKwkJCXBv
d2VyLWRvbWFpbnMgPSA8JnB3cmMgUFdSQ19UN19VU0JfQ09NQl9JRD47Cj4gKwkJCXJlc2V0cyA9
IDwmcmVzZXQgUkVTRVRfVVNCPiwgPCZyZXNldCBSRVNFVF9VMkRSRD47Cj4gKwkJCXBoeXMgPSA8
JnVzYjJfcGh5MT47Cj4gKwkJCXBoeS1uYW1lcyA9ICJ1c2IyLXBoeSI7Cj4gKwkJCXVzYjItbHBt
LWRpc2FibGU7Cj4gKwkJCXN0YXR1cyA9ICJkaXNhYmxlZCI7Cj4gKwkJfTsKPiArCj4gKwkJdXNi
MDogdXNiQGZkZTAwMDAwIHsKPiArCQkJY29tcGF0aWJsZSA9ICJhbWxvZ2ljLHQ3LXVzYiI7Cj4g
KwkJCXJlZyA9IDwweDAgMHhmZGUwMDAwMCAweDAgMHg4MDAwPjsKPiArCQkJY2xvY2tzID0gPCZj
bGtjX3BlcmlwaHMgQ0xLSURfU1lTX1VTQj47Cj4gKwkJCWludGVycnVwdHMgPSA8R0lDX1NQSSAx
MzAgSVJRX1RZUEVfRURHRV9SSVNJTkc+Owo+ICsJCQlwb3dlci1kb21haW5zID0gPCZwd3JjIFBX
UkNfVDdfVVNCX0NPTUJfSUQ+Owo+ICsJCQlyZXNldHMgPSA8JnJlc2V0IFJFU0VUX1VTQj4sIDwm
cmVzZXQgUkVTRVRfVTNEUkQ+Owo+ICsJCQlwaHlzID0gPCZ1c2IyX3BoeTA+Owo+ICsJCQlwaHkt
bmFtZXMgPSAidXNiMi1waHkiOwo+ICsJCQl1c2IyLWxwbS1kaXNhYmxlOwo+ICsJCQlzdGF0dXMg
PSAiZGlzYWJsZWQiOwo+ICsJCX07CgpbU2V2ZXJpdHk6IE1lZGl1bV0KU2hvdWxkIHRoZSB1c2Iw
IGFuZCB1c2IxIGludGVycnVwdHMgdXNlIElSUV9UWVBFX0xFVkVMX0hJR0ggaW5zdGVhZCBvZgpJ
UlFfVFlQRV9FREdFX1JJU0lORz8KCkJvdGggbm9kZXMgYmluZCB0byB4aGNpLXBsYXQsIHdoaWNo
IHJlcXVlc3RzIHRoZSBJUlEgd2l0aCBJUlFGX1NIQVJFRAphbmQgbm8gZWRnZS1yZXRyaWdnZXIg
aGFuZGxpbmcsIHdoaWxlIGdpY19jb25maWd1cmVfaXJxKCkgcHJvZ3JhbXMgdGhlCkdJQy00MDAg
U1BJIGFzIGVkZ2UtdHJpZ2dlcmVkLiAgT3RoZXIgQW1sb2dpYyBTb0NzIChzdWNoIGFzCm1lc29u
LWcxMi1jb21tb24uZHRzaSkgdXNlIElSUV9UWVBFX0xFVkVMX0hJR0ggZm9yIHRoZWlyIFVTQiBu
b2Rlcy4KCklmIFNQSSAxMzAgYW5kIDEzMSBhcmUgbGV2ZWwtc2Vuc2l0aXZlIGluIFQ3IHNpbGlj
b24sIGEgbGluZSBhbHJlYWR5CmFzc2VydGVkIGJlZm9yZSByZXF1ZXN0X2lycSgpIChmb3IgZXhh
bXBsZSBhY3Jvc3MgYSB3YXJtIHJlYm9vdCkgd2lsbApub3QgcHJvZHVjZSBhIHJpc2luZyBlZGdl
LCBsZWFkaW5nIHRvIG1pc3NlZCBpbnRlcnJ1cHRzIGFuZCBzdGFsbGVkIFVTQgpldmVudCByaW5n
cy4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hz
ZXQvMjAyNjEyMTIxMDMwNTUuMTcwODYyLTEtdGFudXJlQGxpbnV4LmNvbT9wYXJ0PTUKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMg
bWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlz
dHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
