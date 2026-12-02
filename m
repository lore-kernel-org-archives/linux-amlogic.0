Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75508606A31A
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 11:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nYGlyYVa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SedEu/Z9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ySka0Gh7X3zsK4O0EQyy86yISV8zPVFEUetBtOvV9lY=; b=nYGlyYVafdAC6Xne33sLtypYj1
	er6aH7wIk+AeFqp+RNlsG86vrnsieXFNlY8/YryZB/uJiCzatsXX+Z8w95/LsU+aJABWUXEuZHc7R
	yKrB+/Xk27/FW4Wkp9RsPQiYzt/HiUEpWrQmnOkeeuhkvGbXrwHgkAYWj3ljEBy8b51A38ZE4GNO7
	mkvofZ3gCqAvuZg6wB3+hdGml1yHi56WEQvDJ31LGFYkxKA7XZifshy518WUwyofveLIVjFjimL2M
	UMosBdP3aKk3c2BDe+gxFZw9MP9ynz3CTnelEkp3LPoudgXKt7iBrdUWulzQTHhYG6dqaqh01jTpH
	NyWwwbjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYi8j-0000000BGDS-0Lx2;
	Wed, 02 Dec 2026 11:04:45 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYi8h-0000000BGD8-3T6t
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 11:04:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6E23644F92;
	Wed,  2 Dec 2026 11:04:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB6161F000C1;
	Wed,  2 Dec 2026 11:04:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796209483;
	bh=LKL2lpi0mlmx2Mxs8yjtYzj/gdo16kkWX9nGTqOI/Os=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SedEu/Z9noz0nesHzqcql1ulbIqpbYJTLTT+EceSlqzZvZWXbjnV+gbxm0LSsyssX
	 B3PDyJ3e/j04jbhrF50Z9smRrXaL5M5x7wpWvOCDix0Q2iay3Qh1XFW8+aFptSFueo
	 W/Mj1cMz6CtRCYMvQgqx3IoAR9h5z/JZlEpMCWjnly56Oi0VQqS4X3rPTBE/Txxn2B
	 KP8a3XC9sUjr1N5brRhYrR0MKvQte/Cd/xTsmHMvY4kGgdzF+Qgt4zAvDycpn0QKzP
	 w7Y7sjKexM4nwT0mbKniiA8AGGKQpfn2HaMHVfgVK8VsbCi3GPIP9cL92nqJIV9PH4
	 rKRHPE8j77QWA==
Message-ID: <sashiko-outbox-245559@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 22/35] arm64: dts: amlogic: a1: add crypto node
To: "Jose Nieto" <jnieto.alaber@gmail.com>, "Corentin Labbe" <clabbe@baylibre.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Kevin Hilman" <khilman@baylibre.com>, "Jerome
 Brunet" <jbrunet@baylibre.com>, "Martin Blumenstingl" <martin.blumenstingl@googlemail.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Alexey Romanov" <romanov.alexey2000@gmail.com>
In-Reply-To: <20261202101036.116145-2-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-2-jnieto.alaber@gmail.com>
Date: Wed, 02 Dec 2026 11:04:42 +0000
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIGNyeXB0bzogYW1sb2dpYzog
c3B1cmlvdXMgMC1ieXRlIERNQSBkZXNjcmlwdG9yIGtpY2tlZCBvbgogIG5vbi1maW5hbCB1cGRh
dGUoKQotLQoKY29tbWl0IGZmOTY0Yzk2YjQxMDA0Mjg3MzA1OTNiNTYwNzU3NWQ3MGE1Y2RjZTYK
QXV0aG9yOiBBbGV4ZXkgUm9tYW5vdiA8cm9tYW5vdi5hbGV4ZXkyMDAwQGdtYWlsLmNvbT4KCmFy
bTY0OiBkdHM6IGFtbG9naWM6IGExOiBhZGQgY3J5cHRvIG5vZGUKClRoaXMgY29tbWl0IGFkZHMg
dGhlIGNyeXB0byBlbmdpbmUgYW5kIGNsazgxIGRldmljZSB0cmVlIG5vZGVzIGZvciBBbWxvZ2lj
CkExIFNvQ3MgdG8gZW5hYmxlIGhhcmR3YXJlIFNIQSBhbmQgQUVTIGFjY2VsZXJhdGlvbi4KCj4g
ZGlmZiAtLWdpdCBhL2FyY2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9tZXNvbi1hMS5kdHNpIGIv
YXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL21lc29uLWExLmR0c2kKPiBpbmRleCA2ZjZhNjE0
NWNiYTEyLi4zOTYyNjBiN2IzOTg5IDEwMDY0NAo+IC0tLSBhL2FyY2gvYXJtNjQvYm9vdC9kdHMv
YW1sb2dpYy9tZXNvbi1hMS5kdHNpCj4gKysrIGIvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2lj
L21lc29uLWExLmR0c2kKPiBAQCAtNjg2LDYgKzY4NiwxNCBAQCBzZF9lbW1jOiBtbWNAMTAwMDAg
ewo+ICAJCQkJYXNzaWduZWQtY2xvY2tzID0gPCZjbGtjX3BlcmlwaHMgQ0xLSURfU0RfRU1NQz47
Cj4gIAkJCQlhc3NpZ25lZC1jbG9jay1yYXRlcyA9IDwyNDAwMDAwMD47Cj4gIAkJCX07Cj4gKwo+
ICsJCQljcnlwdG86IGNyeXB0b0A2MDAwIHsKPiArCQkJCWNvbXBhdGlibGUgPSAiYW1sb2dpYyxh
MS1jcnlwdG8iOwo+ICsJCQkJcmVnID0gPDB4MCAweDYwMDAgMHgwIDB4NDg+Owo+ICsJCQkJaW50
ZXJydXB0cyA9IDxHSUNfU1BJIDEyMCBJUlFfVFlQRV9FREdFX1JJU0lORz47Cj4gKwkJCQljbG9j
a3MgPSA8JmNsazgxPjsKPiArCQkJCXBvd2VyLWRvbWFpbnMgPSA8JnB3cmMgUFdSQ19ETUFfSUQ+
Owo+ICsJCQl9Owo+ICAJCX07CgpbU2V2ZXJpdHk6IEhpZ2hdCkNhbiBhIG5vbi1maW5hbCBTSEEg
dXBkYXRlKCkgaW4gdGhlIGhhc2hlciBkcml2ZXIgKGFkZGVkIGVhcmxpZXIgaW4gdGhpcwpzZXJp
ZXMgaW4gY29tbWl0ICJjcnlwdG86IGFtbG9naWMgLSBJbnRyb2R1Y2UgaGFzaGVyIikgcXVldWUg
YW5kIGtpY2sgYQpzcHVyaW91cyAwLWJ5dGUgRE1BIGRlc2NyaXB0b3IgYXQgcGh5c2ljYWwgYWRk
cmVzcyAwPwoKZHJpdmVycy9jcnlwdG8vYW1sb2dpYy9hbWxvZ2ljLWd4bC1oYXNoZXIuYzptZXNv
bl9oYXNoZXJfZG9fb25lX3JlcXVlc3QoKSB7CgkuLi4KCQltZXNvbl9zZXR1cF9zdGF0ZV9kZXNj
cygmY3R4KTsKCgkJaWYgKHJjdHgtPnBhcnRpYWxfc2l6ZSAmJiByY3R4LT5wYXJ0aWFsX3NpemUg
PCBibG9ja3NpemUpIHsKCQkJcmV0ID0gbWVzb25fZmlsbF9wYXJ0aWFsX2J1ZmZlcigmY3R4LCBs
ZW4pOwoJCQlpZiAocmV0KQoJCQkJZ290byBmYWlsOwoJCX0gZWxzZSBpZiAobGVuICYmIGxlbiA8
IGJsb2Nrc2l6ZSkgewoJCQltZW1jcHkocmN0eC0+cGFydGlhbCwgc2dfdmlydChjdHguc3JjX3Nn
KSArIGN0eC5zcmNfb2Zmc2V0LCBsZW4pOwoKCQkJcmN0eC0+cGFydGlhbF9zaXplID0gbGVuOwoJ
CQljdHgubmJ5dGVzIC09IGxlbjsKCQkJY3R4LnNyY19vZmZzZXQgKz0gbGVuOwoJCX0gZWxzZSBp
ZiAobGVuKSB7CgkuLi4KCQlpZiAoIWN0eC50b2RvICYmIGN0eC5uYnl0ZXMpCgkJCWNvbnRpbnVl
OwoKCQlpZiAoIWN0eC50b2RvICYmIHJjdHgtPmZpbmFsX3JlcSAmJiByY3R4LT5wYXJ0aWFsX3Np
emUpCgkJCWNvbnRpbnVlOwoKCQlpZiAoIWN0eC50b2RvICYmICFyY3R4LT5maW5hbF9yZXEgJiYg
IWN0eC50bG9mZnNldCkKCQkJY29udGludWU7CgoJCWlmIChtZXNvbl9zZXR1cF9kYXRhX2Rlc2Nz
KCZjdHgpKSB7CgkJCXJldCA9IG1lc29uX2tpY2tfaGFyZHdhcmUoJmN0eCk7CgkJCWlmIChyZXQp
CgkJCQlnb3RvIGZhaWw7CgkJfQp9CgpGb3IgYSBub24tZmluYWwgdXBkYXRlKCkgd2hvc2UgbGVu
Z3RoIGlzIGdyZWF0ZXIgdGhhbiBvbmUgNjQtYnl0ZSBibG9jawpidXQgbm90IGEgbXVsdGlwbGUg
b2YgNjQgKGZvciBleGFtcGxlLCAxMDAgYnl0ZXMpLCB0aGUgZmlyc3QgaXRlcmF0aW9uCnF1ZXVl
cyB0aGUgNjQtYnl0ZSBibG9jayBhdCBmbG93LT50bFswXSwgaW5jcmVtZW50cyBjdHgudGxvZmZz
ZXQsIGFuZApsZWF2ZXMgY3R4Lm5ieXRlcyA9IDM2LiAgQmVjYXVzZSBjdHgubmJ5dGVzIGlzIG5v
bi16ZXJvLAptZXNvbl9zZXR1cF9kYXRhX2Rlc2NzKCkgZG9lcyBub3Qgc2V0IERFU0NfTEFTVCBh
bmQgZG9lcyBub3Qga2ljayB0aGUKaGFyZHdhcmUuCgpJbiB0aGUgbmV4dCBpdGVyYXRpb24sIHRo
ZSByZW1haW5pbmcgMzYgYnl0ZXMgYXJlIGNvcGllZCBpbnRvCnJjdHgtPnBhcnRpYWwsIHNldHRp
bmcgY3R4Lm5ieXRlcyA9IDAgd2hpbGUgY3R4LnRvZG8gPSAwIGFuZApjdHguc3JjX2FkZHIgPSAw
LiAgQmVjYXVzZSBjdHgubmJ5dGVzIGlzIDAsIHJjdHgtPmZpbmFsX3JlcSBpcyBmYWxzZSwgYW5k
CmN0eC50bG9mZnNldCBpcyBub24temVybywgbm9uZSBvZiB0aGUgdGhyZWUgY29udGludWUgY2hl
Y2tzIG1hdGNoLgpFeGVjdXRpb24gZmFsbHMgdGhyb3VnaCB0byBtZXNvbl9zZXR1cF9kYXRhX2Rl
c2NzKCkgYW5kCm1lc29uX2tpY2tfaGFyZHdhcmUoKSwgYXBwZW5kaW5nIGFuIGV4dHJhIDAtYnl0
ZSBTSEEgZGVzY3JpcHRvciB3aXRoCnRfc3JjID0gMCBhbmQgREVTQ19MQVNUICh3aXRob3V0IERF
U0NfRU5EKSB0aGF0IGNvcnJ1cHRzIHRoZSBoYXJkd2FyZSBTSEEKZGlnZXN0IHN0YXRlLiAgVGhl
IHNhbWUgaGFwcGVucyBvbiBhbnkgc3Vic2VxdWVudCBub24tZmluYWwgdXBkYXRlKCkKc2hvcnRl
ciB0aGFuIGJsb2Nrc2l6ZSBvbmNlIHJjdHgtPmJlZ2luX3JlcSBpcyBmYWxzZSwgYmVjYXVzZQpt
ZXNvbl9zZXR1cF9zdGF0ZV9kZXNjcygpIGFkdmFuY2VzIGN0eC50bG9mZnNldCBiZWZvcmUgYnVm
ZmVyaW5nIHRoZSB0YWlsCmJ5dGVzLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8v
c2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwMjEwMDcxNC4xMTU0NjAtMS1qbmlldG8uYWxh
YmVyQGdtYWlsLmNvbT9wYXJ0PTIyCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxp
c3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0
aW5mby9saW51eC1hbWxvZ2ljCg==
