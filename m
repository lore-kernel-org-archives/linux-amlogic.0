Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72DBA606A31F
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 12:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hjLMSdff;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1F6KuHE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=U/TiJ6JOSRa2LFnkBJztakZvN3/r9Sv9JOxg8Loyq9E=; b=hjLMSdff4IA+ug6OY+n/uBCvRl
	miOYpySifwlaDY8MwLMN5NLec5kIbCw61iOMJTD1Z8ytpuf/7iVpSif76qg73iRUTUcl74YErUlDQ
	5IecjTs9zcRcJ5cPcWN9V1KgYQDUStwqeytjB5YkbOjPf9dmY3RtX3CAbLz6KUdpptU2qKCHpuMqQ
	V+m9HWxfdDYGF++zmw+09pD7NKsEGrN3a4c5oUWVI391GgKYHqHIGXnlATaYz3KOTPGUsUA9s0sUY
	pgFXjVpIxdyygsM5ZfzolisA6/LUrgSSOe2XHDJlwOToRW4IKSIMuLKP2v5G+vpg+Xd7WfaaLXIxZ
	MBS8/cIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xispw-00000005cM0-03Dc;
	Wed, 30 Dec 2026 12:31:24 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xispu-00000005cLI-0qQ3
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 12:31:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 51C1160EE8;
	Wed, 30 Dec 2026 12:31:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B873B1F000D9;
	Wed, 30 Dec 2026 12:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798633881;
	bh=VuaaYi8Lz5GBwwKBqqACLYKOT3aMSomn3w7+WmOipOM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K1F6KuHEBhBS0K/gO/FwBz8ZIM39T5erzMdi4Bt4/qwX45UTMKRzlXG81bQDQc8k+
	 Q33evbRbG5A8aSrSmCFVBdiZzrfrmszUMi586HSpfbUmjkA6dEbLkLv/y7TP5vdjKE
	 8TKXl6dUjn+S16P6Er9FgCsOcpxT8LsxAegZhCtP7vJKu8YJG/Q4eBMV4aGLQZMR6R
	 igcerhuE4N9WKxkZtjwvNP3QIGGxrRD0yjeHBE2jhZn3Z4iub/wXMiw8WAEKJKNcgq
	 6KCn1tzWGLdr1/w0E99cU8bqQgHHe8tXORAe1TbbARtE2c6jfZtSc+aVKeXrBTaonN
	 iNUuMK9CnTuUg==
Message-ID: <sashiko-outbox-292795@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v5 02/16] clk: divider: Reject a zero rate in
 divider_get_val()
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261230-meson_refactor_n-v5-2-d2400c9284d9@amlogic.com>
References: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
 <20261230-meson_refactor_n-v5-2-d2400c9284d9@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 12:31:20 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gY2xrOiBkaXZpZGVyOiB1
bmNoZWNrZWQgZGl2aWRlcl9nZXRfdmFsKCkgY2FsbGVycyBjb3JydXB0CiAgTU1JTyByZWdpc3Rl
cnMKLS0KCmNvbW1pdCAzNzViZDg1ZjRkZGVhMGE4MWNmMmE2N2VjMWQ1YTVjZTU2MGI4YzJkCkF1
dGhvcjogSmlhbiBIdSA8amlhbi5odUBhbWxvZ2ljLmNvbT4KCmNsazogZGl2aWRlcjogUmVqZWN0
IGEgemVybyByYXRlIGluIGRpdmlkZXJfZ2V0X3ZhbCgpCgpUaGlzIGNvbW1pdCBtYWtlcyBkaXZp
ZGVyX2dldF92YWwoKSByZXR1cm4gLUVJTlZBTCB3aGVuIHJhdGUgaXMgemVybywKYXZvaWRpbmcg
YSBkaXZpc2lvbiBieSB6ZXJvIGluIERJVl9ST1VORF9VUF9VTEwoKS4KCkxpbms6IGh0dHBzOi8v
bG9yZS5rZXJuZWwub3JnL2FsbC9zYXNoaWtvLW91dGJveC0yNjA5NDhAa2VybmVsLm9yZy8KCj4g
ZGlmZiAtLWdpdCBhL2RyaXZlcnMvY2xrL2Nsay1kaXZpZGVyLmMgYi9kcml2ZXJzL2Nsay9jbGst
ZGl2aWRlci5jCj4gaW5kZXggNzMxZWIwMGY3YmVkZS4uYTdiNzUyOTM0OTM1YiAxMDA2NDQKPiAt
LS0gYS9kcml2ZXJzL2Nsay9jbGstZGl2aWRlci5jCj4gKysrIGIvZHJpdmVycy9jbGsvY2xrLWRp
dmlkZXIuYwo+IEBAIC00MzYsNiArNDM2LDkgQEAgaW50IGRpdmlkZXJfZ2V0X3ZhbCh1bnNpZ25l
ZCBsb25nIHJhdGUsIHVuc2lnbmVkIGxvbmcgcGFyZW50X3JhdGUsCj4gIHsKPiAgCXVuc2lnbmVk
IGludCBkaXYsIHZhbHVlOwo+ICAKPiArCWlmICghcmF0ZSkKPiArCQlyZXR1cm4gLUVJTlZBTDsK
PiArCj4gIAlkaXYgPSBESVZfUk9VTkRfVVBfVUxMKCh1NjQpcGFyZW50X3JhdGUsIHJhdGUpOwo+
ICAKPiAgCWlmICghX2lzX3ZhbGlkX2Rpdih0YWJsZSwgZGl2LCBmbGFncykpCgpbU2V2ZXJpdHk6
IE1lZGl1bV0KQ2FuIHJldHVybmluZyAtRUlOVkFMIGhlcmUgY29ycnVwdCBjbG9jayByZWdpc3Rl
cnMgaW4gY2FsbGVycyB0aGF0IGRvIG5vdApjaGVjayBkaXZpZGVyX2dldF92YWwoKSBmb3IgbmVn
YXRpdmUgZXJyb3JzPwoKUHJldmlvdXNseSwgd2hlbiB0YWJsZSBpcyBOVUxMIGFuZCBDTEtfRElW
SURFUl9QT1dFUl9PRl9UV08gaXMgdW5zZXQsCl9pc192YWxpZF9kaXYoKSBhbHdheXMgcmV0dXJu
ZWQgdHJ1ZSBhbmQgdGhlIHJlc3VsdCB3YXMgbWFza2VkIHRvIHdpZHRoCmJpdHMuICBOb3cgYSB6
ZXJvIHJhdGUgZnJvbSBjbGtfY2hhbmdlX3JhdGUoKSByZXR1cm5zIC1FSU5WQUwgKDB4ZmZmZmZm
ZWEKYXMgdTMyKSB0byBjYWxsZXJzIHRoYXQgc3RvcmUgaXQgdW5zaWduZWQgYW5kIHdyaXRlIGl0
IHVubWFza2VkOgoKZHJpdmVycy9jbGsvc3ByZC9kaXYuYzpzcHJkX2Rpdl9oZWxwZXJfc2V0X3Jh
dGUoKSB7CiAgICAuLi4KCXZhbCA9IGRpdmlkZXJfZ2V0X3ZhbChyYXRlLCBwYXJlbnRfcmF0ZSwg
TlVMTCwKCQkJICAgICAgZGl2LT53aWR0aCwgMCk7CgoJcmVnbWFwX3JlYWQoY29tbW9uLT5yZWdt
YXAsIGNvbW1vbi0+cmVnICsgZGl2LT5vZmZzZXQsICZyZWcpOwoJcmVnICY9IH5HRU5NQVNLKGRp
di0+d2lkdGggKyBkaXYtPnNoaWZ0IC0gMSwgZGl2LT5zaGlmdCk7CgoJcmVnbWFwX3dyaXRlKGNv
bW1vbi0+cmVnbWFwLCBjb21tb24tPnJlZyArIGRpdi0+b2Zmc2V0LAoJCQkgIHJlZyB8ICh2YWwg
PDwgZGl2LT5zaGlmdCkpOwogICAgLi4uCn0KCldyaXRpbmcgYW4gdW5tYXNrZWQgLUVJTlZBTCA8
PCBzaGlmdCBpbnRvIHNoYXJlZCBjbG9jayByZWdpc3RlcnMgY2xvYmJlcnMKYWRqYWNlbnQgZ2F0
ZXMsIG11eCBzZWxlY3RvcnMsIG9yIHNpYmxpbmcgZGl2aWRlcnMuICBTZXZlcmFsIG90aGVyIGRy
aXZlcnMKKGluY2x1ZGluZyBkc2lfcGxsXzE0bm1fcG9zdGRpdl9zZXRfcmF0ZSgpLCBzZzIwNDJf
Y2xrX2RpdmlkZXJfc2V0X3JhdGUoKSwKcnpnM3NfZGl2X2Nsa19zZXRfcmF0ZSgpLCBhbmQgY2N1
X2Rpdl9zZXRfcmF0ZSgpKSBoYXZlIHRoZSBzYW1lIGlzc3VlLgoKQ2FsbGVycyBvZiBkaXZpZGVy
X2dldF92YWwoKSBzaG91bGQgc3RvcmUgdGhlIHJlc3VsdCBpbiBhIHNpZ25lZCBpbnQgYW5kCnJl
dHVybiBlYXJseSBvbiBuZWdhdGl2ZSB2YWx1ZXMgYmVmb3JlIG1vZGlmeWluZyBoYXJkd2FyZSBy
ZWdpc3RlcnMuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8j
L3BhdGNoc2V0LzIwMjYxMjMwLW1lc29uX3JlZmFjdG9yX24tdjUtMC1kMjQwMGM5Mjg0ZDlAYW1s
b2dpYy5jb20/cGFydD0yCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmlu
ZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9s
aW51eC1hbWxvZ2ljCg==
