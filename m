Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C5B606A339
	for <linux-amlogic@archiver.kernel.org>; Tue, 22 Dec 2026 05:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CFWLR9ca;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VotSNh7U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LSV67octXgiAWctHsLJE1Y6H5GZX4alCrreoSaEsZIc=; b=CFWLR9ca/k7406Hqqc+pJZcY3O
	36Scxvd9efdoHmidKFV2+9QP2iH0whE7xt6+WnmYQJErPwy6n02wyQw9q2vjaUkqyL2a0+75VHAnH
	9ogRCJm+OZ8ord+8FL264s3Hu7CCfjvDIe3azRvcMYSwNSamIBmO8Uq++++U7pUhrXwYQukATbwa0
	Q91SjxqegJ625bGGaaGB4xyIMX2SmNpvX4EEJB2NzaFnyUPALsIoqoMmFj/f/tGonfytKqICwD36W
	88CKROqedRbhfd7rkEOFJ9mJGy9Y2iizGgw2rZ1rB++2zqKOjR4+Jxro+m2YSW7IAltBmqzXeLfSs
	/KN/fE3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfsAK-00000009jT1-41jZ;
	Tue, 22 Dec 2026 05:12:00 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfsAK-00000009jSq-1ik3
	for linux-amlogic@lists.infradead.org;
	Tue, 22 Dec 2026 05:12:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7A329404D6;
	Tue, 22 Dec 2026 05:11:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 384031F000D9;
	Tue, 22 Dec 2026 05:11:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797916319;
	bh=Srw6ZKFGhyihuJl729cfalUBN2t1Ry1pccQEagUM31g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VotSNh7UDaFMA4hkrnUDEFHa9uOcGpvOEfsG55na9ZdmvTDk7RQ/5ndIwvNuj9rpM
	 q6WRIwdAZUrhxHlEE50mNaIMzJEittajzkjsxnewtM2QYrNfoBHIeIKEAZavtjuI0e
	 Mf0iR/teFcmKklm1413tPo4cvNr7uTqt8+8wIb9zUrMikSLk08o1o+HS+J+FKjUCVZ
	 TFB1FJJkW9VRBhuO1aN+kZkpOhyei94vYycwZbFh0uyg+5fPimQaGOho1QVDTz+jtu
	 CWTaZKBzN8GOb1wrMN2CKk3GGFau61+wVQ9+OGjnGWqlA6HtLVxFzIwFuW5anZzzC3
	 djo9IrixwqlHQ==
Message-ID: <sashiko-outbox-283789@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] PCI: dwc: Let drivers set the advertised L0s
 exit latency
To: "Igor Velkov" <iav@iav.lv>
Cc: linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261222-b4-pci-meson-n-fts-v3-1-5f84858b41d5@iav.lv>
References: <20261222-b4-pci-meson-n-fts-v3-0-5f84858b41d5@iav.lv>
 <20261222-b4-pci-meson-n-fts-v3-1-5f84858b41d5@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 05:11:58 +0000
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gUENJOiBkd2M6IGVwOiBtaXNz
aW5nIFBDSV9FWFBfTE5LQ0FQX0wwU0VMIG1pcnJvciB0byBzZWNvbmRhcnkKICBFUCBmdW5jdGlv
bnMKLS0KCmNvbW1pdCBhOTU5Nzg3ZWIyMzUzODUyNGRlYjkzNTFiY2FjMWQ2ZWM5NjIyYzE1CkF1
dGhvcjogSWdvciBWZWxrb3YgPGlhdkBpYXYubHY+CgpQQ0k6IGR3YzogTGV0IGRyaXZlcnMgc2V0
IHRoZSBhZHZlcnRpc2VkIEwwcyBleGl0IGxhdGVuY3kKClRoaXMgY29tbWl0IGFkZHMgYW4gbDBz
X2V4aXRfbGF0ZW5jeSBmaWVsZCB0byBzdHJ1Y3QgZHdfcGNpZSBhbmQgcHJvZ3JhbXMKUENJX0VY
UF9MTktDQVBfTDBTRUwgaW4gZHdfcGNpZV9zZXR1cCgpIHdoZW4gaXQgaXMgbm9uLXplcm8uCgo+
IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BjaS9jb250cm9sbGVyL2R3Yy9wY2llLWRlc2lnbndhcmUu
YyBiL2RyaXZlcnMvcGNpL2NvbnRyb2xsZXIvZHdjL3BjaWUtZGVzaWdud2FyZS5jCj4gaW5kZXgg
ZjdkMjJhN2ExZjRmMy4uZjZkZjViYTQ1NGFlYSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BjaS9j
b250cm9sbGVyL2R3Yy9wY2llLWRlc2lnbndhcmUuYwo+ICsrKyBiL2RyaXZlcnMvcGNpL2NvbnRy
b2xsZXIvZHdjL3BjaWUtZGVzaWdud2FyZS5jCgpbIC4uLiBdCgo+IEBAIC0xMjkxLDYgKzEyOTIs
MTQgQEAgdm9pZCBkd19wY2llX3NldHVwKHN0cnVjdCBkd19wY2llICpwY2kpCj4gIAkJZHdfcGNp
ZV93cml0ZWxfZGJpKHBjaSwgTElOS19XSURUSF9TUEVFRF9DVFJMLCB2YWwpOwo+ICAJfQo+ICAK
PiArCS8qIENvbmZpZ3VyZSB0aGUgYWR2ZXJ0aXNlZCBMMHMgRXhpdCBMYXRlbmN5ICovCj4gKwlp
ZiAocGNpLT5sMHNfZXhpdF9sYXRlbmN5KSB7Cj4gKwkJb2Zmc2V0ID0gZHdfcGNpZV9nZXRfcGNp
ZV9jYXAocGNpKTsKPiArCQl2YWwgPSBkd19wY2llX3JlYWRsX2RiaShwY2ksIG9mZnNldCArIFBD
SV9FWFBfTE5LQ0FQKTsKPiArCQlGSUVMRF9NT0RJRlkoUENJX0VYUF9MTktDQVBfTDBTRUwsICZ2
YWwsIHBjaS0+bDBzX2V4aXRfbGF0ZW5jeSk7Cj4gKwkJZHdfcGNpZV93cml0ZWxfZGJpKHBjaSwg
b2Zmc2V0ICsgUENJX0VYUF9MTktDQVAsIHZhbCk7Cj4gKwl9CgpbU2V2ZXJpdHk6IExvd10KU2hv
dWxkIFBDSV9FWFBfTE5LQ0FQX0wwU0VMIGFsc28gYmUgbWlycm9yZWQgdG8gc2Vjb25kYXJ5IGZ1
bmN0aW9ucyBpbgpkd19wY2llX2VwX2luaXRfbm9uX3N0aWNreV9yZWdpc3RlcnMoKT8KCmR3X3Bj
aWVfc2V0dXAoKSB3cml0ZXMgUENJX0VYUF9MTktDQVAgb25seSBmb3IgRnVuY3Rpb24gMCwgd2hp
bGUKZHdfcGNpZV9lcF9pbml0X25vbl9zdGlja3lfcmVnaXN0ZXJzKCkgbWlycm9ycyBvbmx5IFBD
SV9FWFBfTE5LQ0FQX01MVwphbmQgUENJX0VYUF9MTktDQVBfU0xTIHRvIHNlY29uZGFyeSBmdW5j
dGlvbnMuICBBbnkgbXVsdGktZnVuY3Rpb24KZW5kcG9pbnQgc2V0dGluZyBsMHNfZXhpdF9sYXRl
bmN5IHdvdWxkIHZpb2xhdGUgUENJZSByNy4wIHNlY3Rpb24gNy41LjMuNi4KClNpbmNlIFBDSV9F
WFBfTE5LQ0FQX0wwU0VMIGlzIG5vdCBjb250aWd1b3VzIHdpdGggUENJX0VYUF9MTktDQVBfTUxX
IHwKUENJX0VYUF9MTktDQVBfU0xTLCBtaXJyb3JpbmcgaXQgdGhlcmUgbmVlZHMgYSBzZXBhcmF0
ZQpGSUVMRF9HRVQoKS9GSUVMRF9NT0RJRlkoKSBvciBleHBsaWNpdCBtYXNrLgoKLS0gClNhc2hp
a28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIyMi1i
NC1wY2ktbWVzb24tbi1mdHMtdjMtMC01Zjg0ODU4YjQxZDVAaWF2Lmx2P3BhcnQ9MQoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBt
YWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
