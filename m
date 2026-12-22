Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B00EC606A31A
	for <linux-amlogic@archiver.kernel.org>; Tue, 22 Dec 2026 21:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=it/Qumk6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bp8L6Jqp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2YvVuFqvsk3lqm7LLz2vaQYNHL+tJa6g4PhZe3o3wHY=; b=it/Qumk6N1o2CFh4ZEX9TgW/NS
	7p5N/TBfBLLcK3/br+nvvtd1sbkQ/DUdsFaQ6UtvxS6MFbzTm4zj8WycL873+WQhMN4hhmPN8Uhbw
	fSfryhNMO8adMgapTnCzKbRGu1pMD0YpJEqHuvlyZgXvluoA4g4hWKCF0FWMx5zYwxfuCEGYA1bM7
	Q6HWuvrk8+pzavmogF1rHZuN+kJ8Mvt59UrUHq2rRHnpwen7e6GvkJL+89r5fvKjXfhdQ/UQKZby5
	AVOQYEwcrwVA/VIaeI1kjGC5Moqyd622EeIdiUJ1WBtycBFj0Ci2PsJBhtZgNgHctP6wQ503QWQgr
	hgGsePyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg75f-0000000BaZU-2BwN;
	Tue, 22 Dec 2026 21:08:11 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg75e-0000000BaZM-19BM
	for linux-amlogic@lists.infradead.org;
	Tue, 22 Dec 2026 21:08:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C2D9A4174A;
	Tue, 22 Dec 2026 21:08:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C3DF1F000D9;
	Tue, 22 Dec 2026 21:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973689;
	bh=1R+eQMMDOX5lSn8VVSrO9Y7w8trplkVS/F2I+GXMCRY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bp8L6JqpTNFxRNp4OjGeYGtGa0ltyksvd+QQsHFRxyL9DBCV500O22ofWt31tAa8E
	 Zp4QbQs6AVjrPN2UsQNPoDQ21DjVUWeIwPo4klIF7OQdPgtqgYldnRBGYWaxYWj6Ps
	 z17dL51a62jyG3wy+qL5twAebHZmVyOpzLzv/Z8Mzw5Ls4rWtae8RknASLh+qvEuwR
	 GH50plhujpRjruIidE42plvAh2kEDUVOP4INpCwnDXyhVKQF2nvTyzhtd2AVGYhfFc
	 zL4YXHg+MTH4Fq88IKy5yobSjaN+quQOxaS6w3lFq5UduSC5AYJAh2IG2ymS9rB6JJ
	 mXR+KDQxkBM4A==
Message-ID: <sashiko-outbox-285007@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 06/13] clk: meson: gxbb: enable rate setting for
 vid_pll_div
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261222-aml_pll_clock-v4-6-ea35e7707803@aliel.fr>
References: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
 <20261222-aml_pll_clock-v4-6-ea35e7707803@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 21:08:09 +0000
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
MyBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGNsazogbWVzb246IGd4
YmI6IGxpdmUgcmVwYXJlbnRpbmcgb2YgdmlkX3BsbF9zZWwgd2l0aG91dAogIENMS19TRVRfUEFS
RU5UX0dBVEUKLSBbTWVkaXVtXSBjbGs6IG1lc29uOiBneGJiX3ZpZF9wbGxfZGl2IG1heSBwdWxz
ZSBwcmVzZXQgd2l0aCBoZG1pX3BsbAogIGRpc2FibGVkCi0gW0xvd10gY2xrOiBtZXNvbjogZ3hi
YjogY29tbWl0IG1lc3NhZ2UgY29udHJhZGljdHMgZGlmZiBvbiB2aWRfcGxsCiAgZmxhZ3MKLS0K
CmNvbW1pdCA3NmE0MmRkODRhYTBmYjA3Yzc3ODlkMGUwYmQ0MzYyNDM4YmQ0NmIzCkF1dGhvcjog
Um9uYWxkIENsYXZlYXUgPGxpbnV4LWtlcm5lbC1kZXZAYWxpZWwuZnI+CgpjbGs6IG1lc29uOiBn
eGJiOiBlbmFibGUgcmF0ZSBzZXR0aW5nIGZvciB2aWRfcGxsX2RpdgoKVGhpcyBjb21taXQgc3dp
dGNoZXMgZ3hiYl92aWRfcGxsX2RpdiB0byBtZXNvbl92aWRfcGxsX2Rpdl9vcHMsIGRlZmluZXMg
aXRzCnByZXNldCBiaXRmaWVsZCwgYW5kIHVwZGF0ZXMgdGhlIGNsb2NrIGZsYWdzIG9uIGd4YmJf
dmlkX3BsbF9kaXYgYW5kCmd4YmJfdmlkX3BsbF9zZWwuCgo+IEFkZCBDTEtfT1BTX1BBUkVOVF9F
TkFCTEUgYW5kIENMS19TRVRfUkFURV9HQVRFIHRvIG1ha2Ugc3VyZSB2aWRfcGxsIGlzCj4gZGlz
YWJsZWQgYW5kIGl0cyAiaGRtaV9wbGwiIHBhcmVudCBpcyBlbmFibGVkLgoKW1NldmVyaXR5OiBM
b3ddCkRvZXMgdGhlIGNvbW1pdCBtZXNzYWdlIG1hdGNoIHRoZSBkaWZmPyAgVGhlIGNvZGUgc2V0
cwpDTEtfR0VUX1JBVEVfTk9DQUNIRSB8IENMS19TRVRfUkFURV9HQVRFIG9uIGd4YmJfdmlkX3Bs
bF9kaXYgd2l0aG91dApDTEtfT1BTX1BBUkVOVF9FTkFCTEUsIGFuZCBhbHNvIGFkZHMgQ0xLX01V
WF9ST1VORF9DTE9TRVNUIGFuZCBkcm9wcwpDTEtfU0VUX1JBVEVfTk9fUkVQQVJFTlQgb24gZ3hi
Yl92aWRfcGxsX3NlbCB3aXRob3V0IG1lbnRpb25pbmcgdGhvc2UKY2hhbmdlcy4KCj4gZGlmZiAt
LWdpdCBhL2RyaXZlcnMvY2xrL21lc29uL2d4YmIuYyBiL2RyaXZlcnMvY2xrL21lc29uL2d4YmIu
Ywo+IGluZGV4IDRkNjkyYzI4ZjQ1MmMuLmIyM2FhNDEzYmE5YWIgMTAwNjQ0Cj4gLS0tIGEvZHJp
dmVycy9jbGsvbWVzb24vZ3hiYi5jCj4gKysrIGIvZHJpdmVycy9jbGsvbWVzb24vZ3hiYi5jCgpb
IC4uLiBdCgo+IEBAIC0xOTk1LDcgKzIwMDAsNyBAQCBzdGF0aWMgc3RydWN0IGNsa19yZWdtYXAg
Z3hiYl92aWRfcGxsX2RpdiA9IHsKPiAgCQkJLmluZGV4ID0gLTEsCj4gIAkJfSwKPiAgCQkubnVt
X3BhcmVudHMgPSAxLAo+IC0JCS5mbGFncyA9IENMS19TRVRfUkFURV9QQVJFTlQgfCBDTEtfR0VU
X1JBVEVfTk9DQUNIRSwKPiArCQkuZmxhZ3MgPSBDTEtfR0VUX1JBVEVfTk9DQUNIRSB8IENMS19T
RVRfUkFURV9HQVRFLAo+ICAJfSwKPiAgfTsKCltTZXZlcml0eTogTWVkaXVtXQpBcyByZXBvcnRl
ZCBieSBDaHVhbiBMaXUgb24gUkZDIHYyIFsxXSwgY2FuIG1lc29uX3ZpZF9wbGxfZGl2X3NldF9y
YXRlKCkKcHVsc2UgcHJlc2V0IHdoaWxlIGhkbWlfcGxsIGlzIGRpc2FibGVkPwoKQ0xLX1NFVF9S
QVRFX0dBVEUgZm9yY2VzIGNhbGxlcnMgdG8gdW5wcmVwYXJlIGd4YmJfdmlkX3BsbF9kaXYgKGRp
c2FibGluZwpoZG1pX3BsbCkgYmVmb3JlIGNsa19zZXRfcmF0ZSgpLiAgV2l0aG91dCBDTEtfT1BT
X1BBUkVOVF9FTkFCTEUsCmNsa19jaGFuZ2VfcmF0ZSgpIGxlYXZlcyBoZG1pX3BsbCBzdG9wcGVk
IGR1cmluZyBzZXRfcmF0ZSgpLCBhbmQKbWVzb25fdmlkX3BsbF9kaXZfb3BzIGhhcyBubyBlbmFi
bGUgY2FsbGJhY2sgdG8gcmUtbGF0Y2ggcHJlc2V0IGxhdGVyLgoKUHVsc2luZyBwcmVzZXQgd2hp
bGUgaGRtaV9wbGwgaXMgc3RvcHBlZCBjYW4gcHJldmVudCB0aGUgY3ljbGljIHNoaWZ0CnJlZ2lz
dGVyIGZyb20gbGF0Y2hpbmcgdGhlIG5ldyBkaXZpZGVyLCBsZWF2aW5nIHZpZF9wbGxfZGl2IHN0
dWNrIGxvdyBvciBhdAphIHN0YWxlIHJhdGUuCgpTaW1wbHkgYWRkaW5nIENMS19PUFNfUEFSRU5U
X0VOQUJMRSB3b3VsZCBjYXVzZSBjbGtfZGlzYWJsZV91bnVzZWRfc3VidHJlZSgpCnRvIHRvZ2ds
ZSBoZG1pX3BsbCBhbmQgZGVmZWF0IENMS19JR05PUkVfVU5VU0VEIG9uIGd4YmJfaGRtaV9wbGxf
ZGNvIGFuZApneGxfaGRtaV9wbGxfZGNvOyBsYXRjaGluZyBwcmVzZXQgaW4gYW4gZW5hYmxlIGNh
bGxiYWNrIGFmdGVyIGhkbWlfcGxsIGlzCnJ1bm5pbmcgd291bGQgYXZvaWQgdGhpcy4KClsgLi4u
IF0KCj4gQEAgLTIwMjYsNyArMjAzMiw3IEBAIHN0YXRpYyBzdHJ1Y3QgY2xrX3JlZ21hcCBneGJi
X3ZpZF9wbGxfc2VsID0gewo+ICAJCSAqLwo+ICAJCS5wYXJlbnRfZGF0YSA9IGd4YmJfdmlkX3Bs
bF9wYXJlbnRzLAo+ICAJCS5udW1fcGFyZW50cyA9IEFSUkFZX1NJWkUoZ3hiYl92aWRfcGxsX3Bh
cmVudHMpLAo+IC0JCS5mbGFncyA9IENMS19TRVRfUkFURV9OT19SRVBBUkVOVCB8IENMS19HRVRf
UkFURV9OT0NBQ0hFLAo+ICsJCS5mbGFncyA9IENMS19HRVRfUkFURV9OT0NBQ0hFLAo+ICAJfSwK
PiAgfTsKCltTZXZlcml0eTogTWVkaXVtXQpDYW4gZHJvcHBpbmcgQ0xLX1NFVF9SQVRFX05PX1JF
UEFSRU5UIHdpdGhvdXQgYWRkaW5nIENMS19TRVRfUEFSRU5UX0dBVEUKYWxsb3cgbGl2ZSByZXBh
cmVudGluZyBvZiBneGJiX3ZpZF9wbGxfc2VsIHdoaWxlIHZpZF9wbGwgaXMgZW5hYmxlZD8KCkNM
S19TRVRfUkFURV9HQVRFIG9uIGd4YmJfdmlkX3BsbF9kaXYgb25seSBwcm9wYWdhdGVzIHJhdGUg
cHJvdGVjdGlvbiB1cHdhcmQKdmlhIGNsa19jb3JlX3JhdGVfcHJvdGVjdCgpIHRvIGhkbWlfcGxs
LCBub3QgZG93bndhcmQgdG8gZ3hiYl92aWRfcGxsX3NlbC4KQ2FsbGluZyBjbGtfc2V0X3JhdGUo
KSBvbiB2aWRfcGxsIHdoaWxlIGl0IGlzIGVuYWJsZWQgY2FuIHRoZW4gc3dpdGNoClZJRF9QTExf
QllQQVNTIHdoaWxlIFZJRF9QTExfRU4gaXMgYXNzZXJ0ZWQsIGdsaXRjaGluZyB0aGUgdmlkZW8g
UExMIG91dHB1dC4KClNlcGFyYXRlbHksIGJlY2F1c2UgZ3hiYl92aWRfcGxsIGNhcnJpZXMgQ0xL
X0lHTk9SRV9VTlVTRUQsIENMS19TRVRfUkFURV9HQVRFCm9uIGdhdGUtbGVzcyBneGJiX3ZpZF9w
bGxfZGl2IG9ubHkgY2hlY2tzIHNvZnR3YXJlIHByZXBhcmVfY291bnQgYW5kIGRvZXMgbm90CmVu
c3VyZSBoYXJkd2FyZSBWSURfUExMX0VOIGlzIGRpc2FibGVkIGJlZm9yZSBtZXNvbl92aWRfcGxs
X2Rpdl9zZXRfcmF0ZSgpCnJ1bnMuCgpbMV0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci9iYjRl
MjE3Yi00YzgyLTRlZWMtODA3Yi02OTZmN2MxYTg4YmJAYW1sb2dpYy5jb20KCi0tIApTYXNoaWtv
IEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMjItYW1s
X3BsbF9jbG9jay12NC0wLWVhMzVlNzcwNzgwM0BhbGllbC5mcj9wYXJ0PTYKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGlu
ZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
