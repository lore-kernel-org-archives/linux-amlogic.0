Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54594606A31A
	for <linux-amlogic@archiver.kernel.org>; Tue, 22 Dec 2026 20:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QNnHfje8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fR0zKpM1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ofmbhk2ag41ZrpGaBkU+VMh/4lyMr6AZrHnHAmmd5nU=; b=QNnHfje8VwEmGztYbG0zXpv4TK
	njOz5i2XZORyP8fdEDZo9UGymWwIYKFlrIU+yyNx6ELCn3LpcjUvScnEKGa5U4WfWPJ3/pyjvBoNy
	YfkVzVvyIakWOiysT3qfEYOv4q1c2OSFtv+45yAxaT9BzfTykind1FBPk0/JMaJMNOP6YkdXuj34Y
	sjClxS5xfqMIHNqOA8SuAhaei15pXGu2LOyWJbHZjs6ASk8YfFVqLR5eQyL7ZqMcyM11/NaeAGfjT
	ptAh5PHpVzcRvjisbC1JJ5df8KhLeE8PMbAoV1EbfGW782bbDW7d2wBPtta7u+/IAR3QZ+Mrst2eJ
	6JqT7ILA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6eN-0000000BVvM-3lqf;
	Tue, 22 Dec 2026 20:39:59 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6eM-0000000BVvC-2eFT
	for linux-amlogic@lists.infradead.org;
	Tue, 22 Dec 2026 20:39:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D7AAD60D3B;
	Tue, 22 Dec 2026 20:39:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 686721F000DA;
	Tue, 22 Dec 2026 20:39:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797971997;
	bh=hYIBocty6e3bNNjte4TXnCD/5IxFw9/E/RUehLtLvtU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fR0zKpM1yLtkgvOyw3EL3NfWv2lztgiwcAfvsTO/BjEdXyKy9ZNqs36W1rkkHwPK0
	 /sIVTXm1hihT6FcbtCRLOmMuSAHGaejuJdFikquxVclh4Oshsp7EHyVQ+eGSxLzJTJ
	 HgkPX0PwYSCYEcfoVNm+M9VRQ2x85U8bx3+aiVUWt+Mko515LVGbqhz4OH2eSNwH3A
	 ITUDtA/TR6gnltpTM5XAaytywp+eHMM4X68ruDsOFgAbpZiTlkvQVzqLlHic+Lb1Zs
	 vtemnBZDvfCkEPIWeVRpV5P4/hyc+1CCtHo12vP3iPxLWaaWP9Whsd8VGImupItrTA
	 u0dOLnJSmcLvA==
Message-ID: <sashiko-outbox-284949@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/8] drm/meson: serialize commit programming with IRQ
 removal
To: "Guillaume La Roque" <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261222-meson-flip-fixes-v1-7-888a015f0f3c@baylibre.com>
References: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
 <20261222-meson-flip-fixes-v1-7-888a015f0f3c@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 20:39:57 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSBkcm0vbWVzb246IG1lc29u
X2NydGNfZnJlZV9pcnEoKSBza2lwcyB2Ymxhbmsgc3RvcCB3aGVuCiAgaHdfYWN0aXZlIGlzIGZh
bHNlCi0gW0xvd10gZHJtL21lc29uOiB6ZXJvLUNSVEMgY29tbWl0cyBieXBhc3MgcmVtb3ZhbCBj
aGVjayBpbgogIG1lc29uX2F0b21pY19jb21taXQoKQotLQoKY29tbWl0IDYyOGQyMDA4MTFhYmUw
MGU0YjQ5NzAxNzViMjRjOTMzYmFiOGU0ZjYKQXV0aG9yOiBHdWlsbGF1bWUgTGEgUm9xdWUgPGds
YXJvcXVlQGJheWxpYnJlLmNvbT4KCmRybS9tZXNvbjogc2VyaWFsaXplIGNvbW1pdCBwcm9ncmFt
bWluZyB3aXRoIElSUSByZW1vdmFsCgpUaGlzIGNvbW1pdCBzZXJpYWxpemVzIGF0b21pYyBjb21t
aXQgdGFpbCBwcm9ncmFtbWluZyB3aXRoIHZzeW5jIElSUQpyZW1vdmFsIHVzaW5nIGEgcGVyLUNS
VEMgbXV0ZXgsIHJlamVjdHMgbmV3IGNvbW1pdHMgd2l0aCAtRU5PREVWIG9uY2UgdGhlCklSUSBp
cyByZW1vdmVkLCBhbmQgZnJlZXMgdGhlIElSUSBvbiBib3RoIHVuYmluZCBhbmQgc2h1dGRvd24g
dmlhIGEgZGV2bQphY3Rpb24uCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vbWVzb24v
bWVzb25fY3J0Yy5jIGIvZHJpdmVycy9ncHUvZHJtL21lc29uL21lc29uX2NydGMuYwo+IGluZGV4
IDZjZDBiOWVlZDZjODYuLjZmMmQ5MzMzMjI3MzUgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9ncHUv
ZHJtL21lc29uL21lc29uX2NydGMuYwo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9tZXNvbi9tZXNv
bl9jcnRjLmMKClsgLi4uIF0KCj4gK3ZvaWQgbWVzb25fY3J0Y19mcmVlX2lycSh2b2lkICpkYXRh
KQo+ICt7Cj4gKwlzdHJ1Y3QgbWVzb25fZHJtICpwcml2ID0gZGF0YTsKPiArCXN0cnVjdCBtZXNv
bl9jcnRjICptZXNvbl9jcnRjID0gdG9fbWVzb25fY3J0Yyhwcml2LT5jcnRjKTsKPiArCXZvaWQg
X19pb21lbSAqdmQgPSBwcml2LT5pb19iYXNlICsgbWVzb25fY3J0Yy0+dml1X29mZnNldDsKPiAr
Cj4gKwltdXRleF9sb2NrKCZtZXNvbl9jcnRjLT5od19sb2NrKTsKPiArCVdSSVRFX09OQ0UobWVz
b25fY3J0Yy0+aXJxX3JlbW92ZWQsIHRydWUpOwo+ICsJaWYgKG1lc29uX2NydGMtPmh3X2FjdGl2
ZSkKPiArCQltZXNvbl9jcnRjX3N0b3BfdnN5bmMocHJpdi0+Y3J0Yyk7Cj4gKwlmcmVlX2lycShw
cml2LT52c3luY19pcnEsIHByaXYtPmRybSk7CgpbU2V2ZXJpdHk6IEhpZ2hdCkNhbiBnYXRpbmcg
bWVzb25fY3J0Y19zdG9wX3ZzeW5jKCkgb24gaHdfYWN0aXZlIGNhdXNlIGEgdXNlLWFmdGVyLWZy
ZWUgb24KcHJpdiBhZnRlciB1bmJpbmQ/CgpXaGVuIHRoZSBDUlRDIGhhcyBuZXZlciBiZWVuIGVu
YWJsZWQsIGh3X2FjdGl2ZSBpcyBmYWxzZSBhbmQKZHJtX3ZibGFua19pbml0KCkgbGVhdmVzIHZi
bGFuay0+aW5tb2Rlc2V0IGF0IDAsIHNpbmNlIHRoZSBkcml2ZXIgbmV2ZXIKY2FsbHMgZHJtX2Ny
dGNfdmJsYW5rX3Jlc2V0KCkuICBTa2lwcGluZyBtZXNvbl9jcnRjX3N0b3BfdnN5bmMoKSBsZWF2
ZXMKdmJsYW5rIHVzYWJsZSBhY3Jvc3MgZnJlZV9pcnEoKSBhbmQgZGV2cmVzIHRlYXJkb3duLgoK
QmVjYXVzZSBtZXNvbl9kcnZfdW5iaW5kKCkgdXNlcyBkcm1fZGV2X3VucmVnaXN0ZXIoKSBpbnN0
ZWFkIG9mCmRybV9kZXZfdW5wbHVnKCksIGFuIG9wZW4gRFJNIGZkIGNhbiBzdGlsbCBjYWxsIERS
TV9JT0NUTF9XQUlUX1ZCTEFOSyBhZnRlcgpwcml2IGlzIGZyZWVkIGFuZCBwcml2LT5pb19iYXNl
IGlzIHVubWFwcGVkLiAgVGhhdCByZWFjaGVzCm1lc29uX2NydGNfZW5hYmxlX3ZibGFuaygpIC0+
IG1lc29uX3ZlbmNfZW5hYmxlX3ZzeW5jKHByaXYpLgoKSWYgYSB2YmxhbmsgaW9jdGwgcmFuIGJl
Zm9yZSB1bmJpbmQgb3Igc2h1dGRvd24gd2hpbGUgaHdfYWN0aXZlIHdhcyBmYWxzZSwKdGhpcyBh
bHNvIGxlYXZlcyBoYXJkd2FyZSBWU1lOQyBlbmFibGVkIGFjcm9zcyBmcmVlX2lycSgpIGFuZCB0
cmlnZ2VycyBhCndhcm5pbmcgaW4gZHJtX3ZibGFua19pbml0X3JlbGVhc2UoKS4KCkNhbGxpbmcg
bWVzb25fY3J0Y19zdG9wX3ZzeW5jKHByaXYtPmNydGMpIHVuY29uZGl0aW9uYWxseSBpbgptZXNv
bl9jcnRjX2ZyZWVfaXJxKCkgKG9yIGNhbGxpbmcgZHJtX2NydGNfdmJsYW5rX3Jlc2V0KCkgZHVy
aW5nIENSVEMgaW5pdCkKd291bGQgY2xvc2UgYm90aCBwYXRocy4KClsgLi4uIF0KCj4gZGlmZiAt
LWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9tZXNvbi9tZXNvbl9kcnYuYyBiL2RyaXZlcnMvZ3B1L2Ry
bS9tZXNvbi9tZXNvbl9kcnYuYwo+IGluZGV4IGRiZjVjNzViNTE2ODcuLjYyMGM0N2VkMThiYmYg
MTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL21lc29uL21lc29uX2Rydi5jCj4gKysrIGIv
ZHJpdmVycy9ncHUvZHJtL21lc29uL21lc29uX2Rydi5jCj4gQEAgLTExOSw2ICsxMTksOSBAQCBz
dGF0aWMgaW50IG1lc29uX2F0b21pY19jb21taXQoc3RydWN0IGRybV9kZXZpY2UgKmRldiwKPiAg
Cj4gIAkvKiBBIHJ1bm5pbmcgQ1JUQyBoYXMgb25lIHJlZ2lzdGVyIGNhY2hlIGFuZCBvbmUgcGVu
ZGluZyBldmVudC4gKi8KPiAgCWZvcl9lYWNoX29sZG5ld19jcnRjX2luX3N0YXRlKHN0YXRlLCBj
cnRjLCBvbGQsIG5ldywgaSkgewo+ICsJCWlmIChtZXNvbl9jcnRjX2lzX3JlbW92ZWQoY3J0Yykp
Cj4gKwkJCXJldHVybiAtRU5PREVWOwo+ICsKPiAgCQlpZiAoIW9sZC0+YWN0aXZlIHx8IGRybV9h
dG9taWNfY3J0Y19uZWVkc19tb2Rlc2V0KG5ldykgfHwKPiAgCQkgICAgIW9sZC0+Y29tbWl0IHx8
IGNvbXBsZXRpb25fZG9uZSgmb2xkLT5jb21taXQtPmZsaXBfZG9uZSkpCj4gIAkJCWNvbnRpbnVl
OwoKW1NldmVyaXR5OiBMb3ddCkRvIGF0b21pYyBjb21taXRzIHdpdGggbm8gQ1JUQ3MgaW4gc3Rh
dGUgYnlwYXNzIHRoZSByZW1vdmFsIGNoZWNrIGhlcmU/CgpEUk0gYXRvbWljIGhlbHBlcnMgYWxs
b3cgY29tbWl0cyB0aGF0IG9ubHkgdG91Y2ggdW5ib3VuZCBwbGFuZXMgb3IKY29ubmVjdG9ycywg
c28gZm9yX2VhY2hfb2xkbmV3X2NydGNfaW5fc3RhdGUoKSBydW5zIHplcm8gaXRlcmF0aW9ucy4g
IEFmdGVyCm1lc29uX2Rydl9zdG9wKCksIHN1Y2ggY29tbWl0cyBzdWNjZWVkIGluc3RlYWQgb2Yg
cmV0dXJuaW5nIC1FTk9ERVYsCm11dGF0aW5nIHVuYm91bmQgc29mdHdhcmUgc3RhdGUgYW5kIHF1
ZXVpbmcgY29tbWl0X3dvcmsuCgpDaGVja2luZyBtZXNvbl9jcnRjX2lzX3JlbW92ZWQoY3J0Yykg
d2l0aCBkcm1fZm9yX2VhY2hfY3J0YyhjcnRjLCBkZXYpCmJlZm9yZSB0aGUgc3RhdGUgbG9vcCB3
b3VsZCBjYXRjaCB0aGVzZSBjb21taXRzIHRvby4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBo
dHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMjItbWVzb24tZmxpcC1maXhlcy12
MS0wLTg4OGEwMTVmMGYzY0BiYXlsaWJyZS5jb20/cGFydD03CgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdAps
aW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
