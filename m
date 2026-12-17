Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D3A606A32C
	for <linux-amlogic@archiver.kernel.org>; Thu, 17 Dec 2026 18:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ChmC6ULY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOljGtvR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j9lN/ljnzL9NRtE0LcEPRQVck5qjPueBTeE+xVpqsWo=; b=ChmC6ULYoQadj8eppu45AymnFX
	Ej5Bdmy3dTe+mhGgS7nkgmJh0VcOndbufVXKhQvY5sT60HRjXzuqvrGkhWU2ik5L5WVXg6BF6w0qm
	uSPdhFZhu8Q9beaXqqAXfg58aLuBzU98AkdKkipB3txCABjFNDBPU7PTorFZQDRStT1VaNkuCXl7J
	rP20yB0PYmj6nAMNnU+S/WL0UjC6+zwbIVyYCKHK8EddNMeSA2G1qwZ1EXFo74Z4gCxpmUCuPp09R
	KcHhMVeJtNYc1LnjC/XdxyLk6kUf7XTfuINVN6hURabdU6hMsuDeiFMZt3rXuajHCeGhiEmoXCDr8
	w9N1vRfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGKX-0000000089U-2G1v;
	Thu, 17 Dec 2026 18:35:53 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGKV-0000000088Z-3wER
	for linux-amlogic@lists.infradead.org;
	Thu, 17 Dec 2026 18:35:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A508D45421;
	Thu, 17 Dec 2026 18:35:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63E2F1F000D9;
	Thu, 17 Dec 2026 18:35:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532551;
	bh=FYsPPavnF3r4kmxA3z4CJV+6iChsoJIo33VFxJvgDXc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aOljGtvR3yfUUUIIS/6ZYUhvEbH5AB7Vihdw+K545CxrjvslyiGXw3JcygyYec31u
	 1dSYFCGUqXD9nSbagapObyfAl//IJApuLCXTUUNDGPrgHAA97RIHUCVfl3Yl7reXFl
	 VuBQ4G1cH2AKp2ClHTo9IOq3g8lxy3Xfr72TJvMvXyPCE+ZKB4ClXSUo959ApbnLLI
	 XZAJKDnj6eDrNfPlfRvRILjRTX3dCcWJQ0gjZNPpRALeQpapmQpOkQBuV8AsLjuyeL
	 GTMdtHeN9fWFlIA8bVLog9Nk4y5XjzMNI1qrKkesnjRd3Yk5J2LBxlMeXln97hl8ey
	 gZqXsNt5wx5bg==
Message-ID: <sashiko-outbox-275927@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v3 03/11] clk: meson: vid-pll-div: add set_rate and
 determine_rate support
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261217-aml_pll_clock-v3-3-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
 <20261217-aml_pll_clock-v3-3-a4a73d5a8d9a@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 18:35:50 +0000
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gY2xrOiBtZXNvbjogd3Jv
bmcgcHJlc2V0IGFuZCB2YWwgd3JpdGUgb3JkZXIgaW4KICBtZXNvbl92aWRfcGxsX2Rpdl9zZXRf
cmF0ZSgpCi0tCgpjb21taXQgNDFmMjdjYTMwYWRjYzM5NTNhYWIxOGUyZmM3MzVkNzA3NmFiYWI5
ZgpBdXRob3I6IFJvbmFsZCBDbGF2ZWF1IDxsaW51eC1rZXJuZWwtZGV2QGFsaWVsLmZyPgoKY2xr
OiBtZXNvbjogdmlkLXBsbC1kaXY6IGFkZCBzZXRfcmF0ZSBhbmQgZGV0ZXJtaW5lX3JhdGUgc3Vw
cG9ydAoKVGhpcyBjb21taXQgYWRkcyBhIHByZXNldCBwYXJhbWV0ZXIgdG8gc3RydWN0IG1lc29u
X3ZpZF9wbGxfZGl2X2RhdGEgYW5kCmltcGxlbWVudHMgZGV0ZXJtaW5lX3JhdGUoKSBhbmQgc2V0
X3JhdGUoKSBjYWxsYmFja3MgZm9yIHRoZSBBbWxvZ2ljIHZpZGVvClBMTCBkaXZpZGVyIGRyaXZl
ciwgZXhwb3J0aW5nIG1lc29uX3ZpZF9wbGxfZGl2X29wcy4KCj4gZGlmZiAtLWdpdCBhL2RyaXZl
cnMvY2xrL21lc29uL3ZpZC1wbGwtZGl2LmMgYi9kcml2ZXJzL2Nsay9tZXNvbi92aWQtcGxsLWRp
di5jCj4gaW5kZXggMmEzY2RiZTZkODZhOC4uMGE1YWFkOGIyZjhkZSAxMDA2NDQKPiAtLS0gYS9k
cml2ZXJzL2Nsay9tZXNvbi92aWQtcGxsLWRpdi5jCj4gKysrIGIvZHJpdmVycy9jbGsvbWVzb24v
dmlkLXBsbC1kaXYuYwoKWyAuLi4gXQoKPiArc3RhdGljIGludCBtZXNvbl92aWRfcGxsX2Rpdl9z
ZXRfcmF0ZShzdHJ1Y3QgY2xrX2h3ICpodywgdW5zaWduZWQgbG9uZyByYXRlLAo+ICsJCQkJICAg
ICAgdW5zaWduZWQgbG9uZyBwYXJlbnRfcmF0ZSkKPiArewo+ICsJc3RydWN0IGNsa19yZWdtYXAg
KmNsayA9IHRvX2Nsa19yZWdtYXAoaHcpOwo+ICsJc3RydWN0IG1lc29uX3ZpZF9wbGxfZGl2X2Rh
dGEgKnBsbF9kaXYgPSBtZXNvbl92aWRfcGxsX2Rpdl9kYXRhKGNsayk7Cj4gKwljb25zdCBzdHJ1
Y3QgdmlkX3BsbF9kaXYgKmRpdiA9IG1lc29uX3ZpZF9wbGxfZGl2X2dldF9kaXYocmF0ZSwgcGFy
ZW50X3JhdGUpOwo+ICsKPiArCWlmICghZGl2KQo+ICsJCXJldHVybiAtRUlOVkFMOwo+ICsKPiAr
CS8qIENsZWFyIHNlbCwgcHJlc2V0LCB2YWwgKi8KPiArCW1lc29uX3Bhcm1fd3JpdGUoY2xrLT5t
YXAsICZwbGxfZGl2LT5zZWwsIDApOwo+ICsJbWVzb25fcGFybV93cml0ZShjbGstPm1hcCwgJnBs
bF9kaXYtPnZhbCwgMCk7Cj4gKwo+ICsJaWYgKE1FU09OX1BBUk1fQVBQTElDQUJMRSgmcGxsX2Rp
di0+cHJlc2V0KSkgewo+ICsJCW1lc29uX3Bhcm1fd3JpdGUoY2xrLT5tYXAsICZwbGxfZGl2LT5w
cmVzZXQsIDEpOwo+ICsJCXVzbGVlcF9yYW5nZSgxMCwgMjApOwo+ICsJCW1lc29uX3Bhcm1fd3Jp
dGUoY2xrLT5tYXAsICZwbGxfZGl2LT5wcmVzZXQsIDApOwo+ICsJCXVzbGVlcF9yYW5nZSgxMCwg
MjApOwo+ICsJfQo+ICsKPiArCS8qIFNldHVwIHNlbCwgdGhlbiB2YWwgdW5kZXIgcHJlc2V0ICov
Cj4gKwltZXNvbl9wYXJtX3dyaXRlKGNsay0+bWFwLCAmcGxsX2Rpdi0+c2VsLCBkaXYtPnNoaWZ0
X3NlbCk7Cj4gKwltZXNvbl9wYXJtX3dyaXRlKGNsay0+bWFwLCAmcGxsX2Rpdi0+dmFsLCBkaXYt
PnNoaWZ0X3ZhbCk7Cj4gKwo+ICsJaWYgKE1FU09OX1BBUk1fQVBQTElDQUJMRSgmcGxsX2Rpdi0+
cHJlc2V0KSkgewo+ICsJCW1lc29uX3Bhcm1fd3JpdGUoY2xrLT5tYXAsICZwbGxfZGl2LT5wcmVz
ZXQsIDEpOwo+ICsJCXVzbGVlcF9yYW5nZSgxMCwgMjApOwo+ICsJCW1lc29uX3Bhcm1fd3JpdGUo
Y2xrLT5tYXAsICZwbGxfZGl2LT5wcmVzZXQsIDApOwo+ICsJCXVzbGVlcF9yYW5nZSgxMCwgMjAp
Owo+ICsJfQo+ICsKPiArCXJldHVybiAwOwo+ICt9CgpbU2V2ZXJpdHk6IE1lZGl1bV0KRG9lcyBt
ZXNvbl92aWRfcGxsX2Rpdl9zZXRfcmF0ZSgpIHdyaXRlIHBsbF9kaXYtPnZhbCBhbmQgcGxsX2Rp
di0+cHJlc2V0IGluCnRoZSB3cm9uZyBvcmRlcj8KCkR1cmluZyBzZXR1cCwgcGxsX2Rpdi0+dmFs
IGlzIHdyaXR0ZW4gYmVmb3JlIGFzc2VydGluZyBwbGxfZGl2LT5wcmVzZXQsCndoaWNoIGNvbnRy
YWRpY3RzIGJvdGggdGhlIGNvbW1lbnQgYWJvdmUgaXQgYW5kIHRoZSBleGlzdGluZyBBbWxvZ2lj
CnNlcXVlbmNlIGluIGRyaXZlcnMvZ3B1L2RybS9tZXNvbi9tZXNvbl92Y2xrLmM6bWVzb25fdmlk
X3BsbF9zZXQoKToKCmRyaXZlcnMvZ3B1L2RybS9tZXNvbi9tZXNvbl92Y2xrLmM6bWVzb25fdmlk
X3BsbF9zZXQoKSB7CgkuLi4KCQkvKiBDbGVhciBzZWwgKi8KCQlyZWdtYXBfdXBkYXRlX2JpdHMo
cHJpdi0+aGhpLCBISElfVklEX1BMTF9DTEtfRElWLAoJCQkJICAgMyA8PCAxNiwgMCk7CgkJcmVn
bWFwX3VwZGF0ZV9iaXRzKHByaXYtPmhoaSwgSEhJX1ZJRF9QTExfQ0xLX0RJViwKCQkJCSAgIFZJ
RF9QTExfUFJFU0VULCAwKTsKCQlyZWdtYXBfdXBkYXRlX2JpdHMocHJpdi0+aGhpLCBISElfVklE
X1BMTF9DTEtfRElWLAoJCQkJICAgMHg3ZmZmLCAwKTsKCgkJLyogU2V0dXAgc2VsIGFuZCB2YWwg
Ki8KCQlyZWdtYXBfdXBkYXRlX2JpdHMocHJpdi0+aGhpLCBISElfVklEX1BMTF9DTEtfRElWLAoJ
CQkJICAgMyA8PCAxNiwgc2hpZnRfc2VsIDw8IDE2KTsKCQlyZWdtYXBfdXBkYXRlX2JpdHMocHJp
di0+aGhpLCBISElfVklEX1BMTF9DTEtfRElWLAoJCQkJICAgVklEX1BMTF9QUkVTRVQsIFZJRF9Q
TExfUFJFU0VUKTsKCQlyZWdtYXBfdXBkYXRlX2JpdHMocHJpdi0+aGhpLCBISElfVklEX1BMTF9D
TEtfRElWLAoJCQkJICAgMHg3ZmZmLCBzaGlmdF92YWwpOwoKCQlyZWdtYXBfdXBkYXRlX2JpdHMo
cHJpdi0+aGhpLCBISElfVklEX1BMTF9DTEtfRElWLAoJCQkJICAgVklEX1BMTF9QUkVTRVQsIDAp
OwoJLi4uCn0KCldyaXRpbmcgcGxsX2Rpdi0+dmFsIG91dHNpZGUgcGxsX2Rpdi0+cHJlc2V0IHJp
c2tzIG1pcy1sYXRjaGluZyBvciBnbGl0Y2hpbmcKdGhlIHNoaWZ0LXJlZ2lzdGVyIGRpdmlkZXIg
YW5kIGJyZWFraW5nIHRoZSB2aWRlbyBjbG9jayBvdXRwdXQuCgpJbiB0aGUgY2xlYXIgcGhhc2Ug
YXMgd2VsbCwgcHVsc2luZyBwbGxfZGl2LT5wcmVzZXQgaGlnaCBhbmQgbG93IGxvYWRzIGFuCmFs
bC16ZXJvIHBhdHRlcm4gaW50byB0aGUgc2hpZnQgcmVnaXN0ZXIgYW5kIGFkZHMgMjAtNDAgdXMg
b2YgZGVsYXkgaW5zdGVhZApvZiBzaW1wbHkgY2xlYXJpbmcgcGxsX2Rpdi0+cHJlc2V0IHRvIDAu
CgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0
LzIwMjYxMjE3LWFtbF9wbGxfY2xvY2stdjMtMC1hNGE3M2Q1YThkOWFAYWxpZWwuZnI/cGFydD0z
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1h
bWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0
cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
