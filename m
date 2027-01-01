Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C1A606A31F
	for <linux-amlogic@archiver.kernel.org>; Fri,  1 Jan 2027 17:48:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Dtg14fW3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I3RNRbFY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yIIOmlJIWP9V/NRsCYM82W9cUl/SqUv560LR/13Wdvw=; b=Dtg14fW3l4Y29up8cR7xeaY2RI
	Ny8oOZYMZ9aBxNZvTGoL5MP+4hBdDKONdzYtPf2QWpmtp0uc7x8jiEakSG3Bu9Oe1bQZYfHm2zOeA
	H9EYEI/KejJmtRRCt8QkFBIQ3XHJlDejvPyt4VHt8DeS0R1caZgBCVgLNQMSJjuJG62l4WObcsJh6
	DU1FjQxHVHvZd9iCANYCybiYMpHt9nrQtV9zZ/ugTKy2AsI0DQIc1PJX5NteO4BYSU6U/QfDhPcu4
	9+LNJbbvl7IoWVxozVNIVQyvv7lkPv8JSB6hz67UO/XqG/CeMh3FqmjVT6TnfhUpSd0JB6RWzDvNW
	2FLeaFfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgkL-00000001k60-3X2o;
	Fri, 01 Jan 2027 17:48:58 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjL-00000001jWe-3Eu0
	for linux-amlogic@lists.infradead.org;
	Fri, 01 Jan 2027 17:48:23 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so63728755e9.2
        for <linux-amlogic@lists.infradead.org>; Fri, 01 Jan 2027 09:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825658; x=1799430458; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AXvbIRl61GhHqBCMN0C1QuBhuhxo1GTroMIhCzn6iJY=;
        b=I3RNRbFYH9KW3H6fE8gjVpmIzhQb6S3bXVvwsrEoNwUDp9mR+p3fXplP4KyZzjCLff
         agrNi7w87T5ZirFcjK1NKy67mPRVntmyWRnQxC0c8sushPzwUM1DWkox0JKr+x546ED9
         TW5YBu3TA5LCwSfCfDZY9jpgbyF41zEFQ1lgahVWdCM5Z1ivyEb/yOe1A7M5b4eNhydG
         zbEn4pbUnxerzzU/vBsHlL0DNBbvJj4TxuVYwjza0KX+VBIgpRtQBza9+1d88XYHkZAu
         OGGe8kHYPAL+Nw3K8Opy+KMjrOXsUEw2+bfXd3+Js1EILWcz13z1i64grqb1ogGVsLkj
         /zhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825658; x=1799430458;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AXvbIRl61GhHqBCMN0C1QuBhuhxo1GTroMIhCzn6iJY=;
        b=b1MCMJLq+7lBlQfIjZodqMNDbaScvaiROTdsYqQpQEXI241e8StxdTFH8Ky2FD4cwA
         jJAfwsrOAYd1RoZRQ8+9diqT8L3evIJClc7On+TDp3yCCDuBXE0nhrT8XSHy/CLPMO21
         4LQ0rVrJ/9RZ+Ohr8I8CrE1b76DbRiOfaUJwe1umIisxwM0VaBXJ+ahz+d6lHNzr/VAK
         8CjSaG1EQOJ45KtkloAWS7DQcK86S0v+FYR45epjx7c4ZfeotiLvri1Z2kzNDoz6EJT3
         csUsNTg3/Em2Z86J3ReSe5F7uvIGQ2ef7/AE6MKKW7u9tzozpm2nouTHYGUrTYPMSC4D
         ppCg==
X-Forwarded-Encrypted: i=1; AL+hErGmkJNq2OaezneFw15j5PJ6xFt397uUBCIa3QabF3TYbWtnL54o/LJ+uFOoD76pl12UEVbAPKZixvyNubXg@lists.infradead.org
X-Gm-Message-State: AB4q+uES4c+DPyLb4rle2Qc8dhygpWOzvian1AqnirUDyGGsExj8MwiI
	/yxFyHTIROGkKxkPx86B3CBZR/ljAWVDCNsgwe8eLWSfyVOvxIXPVb8n
X-Gm-Gg: AZFdTZeG13I276Wo05LdDXy10LvL6ECUKsTKo1BrA9y2akS/SBQ0VRoFO6yFr22JO06
	YlWcQ94bojdTMJIbA4npvL/OTbV6Tuor8TeZPl97ydh96EjweE71BXgC7RpSiGP6qyjeX2qPnPE
	Kp7zCElPeil7WbuVr4rDcodbu9SEiLJsHExCCGf8CrLKgpMZ5HfZQkyk7m98kpMcGh3H2LAUDZU
	uUV2ke12z36JsNLCFKPyN0ZsTpaxHLIwJULtI6THLx/URUdqmjzQgInU6CgbwzkQa3lY0t/vTZq
	EEWmvw22jcdYgpYOS5XG9Bjtj6wXevzU/rjm8OTmJp36WnY+PM74S9lYheDq3Iz5vAJ8f0aL91R
	d7hrRBd8cnunGcQwXxc0zOHPr+ORDwzum7L9Y6ND/+n6l/6NGaZ/73og1ULE0lj27GuHZ5/FavG
	1rktmwpKygCm071itZvZ+tATOQHp1F2iw7VVmzoNo8djUsGxWpUiEhWluAM3K8WAtpYvxFHDxmN
	BVywv00AzVUNc9ft1/8n3nVu/Ht9OQsd+EHJR1RKS900D1EwumMm1dxfFS3Mkp3bFSpJjk83ba5
	23f4WUOsFeBZfDhSUL8vJqzymfq6dCyRVT7MqO7h9n47EO6kKRxiTO2sc4c/BvOeSV+kIPlj+29
	wwC9rtw5YHioBouOj7Vs=
X-Received: by 2002:a05:600c:4e41:b0:4bd:8bd5:f38a with SMTP id 5b1f17b1804b1-4bdcf892644mr474552715e9.10.1798825658055;
        Fri, 01 Jan 2027 09:47:38 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:37 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Subject: [PATCH 04/10] media: meson: vdec: vp9: give back every unused hidden frame
Date: Fri,  1 Jan 2027 18:46:53 +0100
Message-ID: <20270101174659.883-5-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101174659.883-1-sancelot88@gmail.com>
References: <20270101174659.883-1-sancelot88@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_094805_801954_1E48C61C 
X-CRM114-Status: GOOD (  10.36  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Cc: neil.armstrong@linaro.org, nicolas.dufresne@collabora.com, martin.blumenstingl@googlemail.com, khilman@baylibre.com, linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org, doruk@0sec.ai, gregkh@linuxfoundation.org, linux-amlogic@lists.infradead.org, mchehab@kernel.org, sancelot88@gmail.com, linux-arm-kernel@lists.infradead.org, jbrunet@baylibre.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Y29kZWNfdnA5X3JtX25vc2hvd19mcmFtZSgpIHJldHVybnMgYWZ0ZXIgaXQgZnJlZWQgb25lIGhp
ZGRlbiBmcmFtZS4gTm93CnRoYXQgaXQgc2tpcHMgdGhlIGZyYW1lcyBpbiB1c2UsIGl0IHNvbWV0
aW1lcyBmcmVlcyBub25lIGFuZCBuZXZlciBjYXRjaGVzCnVwOiB0aGUgQ0FQVFVSRSBidWZmZXJz
IHJ1biBvdXQgYW5kIHRoZSBkZWNvZGVyIHN0b3BzLiBUaGlzIGhhcHBlbnMgaW4KbGVzcyB0aGFu
IDIgcyBpbiBLb2RpLCB3aXRoIGEgY2xpcCB0aGF0IGhhcyBtYW55IGhpZGRlbiBmcmFtZXMuCgpG
cmVlIGFsbCB0aGUgdW51c2VkIG9uZXMuCgpUaGUgYW5hbHlzaXMsIHRoZSBwYXRjaCBhbmQgdGhp
cyB0ZXh0IHdlcmUgd3JpdHRlbiB3aXRoIGFuIEFJIGFzc2lzdGFudAooQ2xhdWRlIENvZGUpLgoK
Rml4ZXM6IDAwYzQzMDg4YWE2OCAoIm1lZGlhOiBtZXNvbjogdmRlYzogYWRkIFZQOSBkZWNvZGVy
IHN1cHBvcnQiKQpTaWduZWQtb2ZmLWJ5OiBTdMOpcGhhbmUgQU5DRUxPVCA8c2FuY2Vsb3Q4OEBn
bWFpbC5jb20+Ci0tLQogZHJpdmVycy9zdGFnaW5nL21lZGlhL21lc29uL3ZkZWMvY29kZWNfdnA5
LmMgfCA1ICsrLS0tCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9u
cygtKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvc3RhZ2luZy9tZWRpYS9tZXNvbi92ZGVjL2NvZGVj
X3ZwOS5jIGIvZHJpdmVycy9zdGFnaW5nL21lZGlhL21lc29uL3ZkZWMvY29kZWNfdnA5LmMKaW5k
ZXggZGU3Y2NmYjI3Li4wNjdjMDZmYWMgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvc3RhZ2luZy9tZWRp
YS9tZXNvbi92ZGVjL2NvZGVjX3ZwOS5jCisrKyBiL2RyaXZlcnMvc3RhZ2luZy9tZWRpYS9tZXNv
bi92ZGVjL2NvZGVjX3ZwOS5jCkBAIC0xMjU1LDkgKzEyNTUsOSBAQCBzdGF0aWMgYm9vbCBjb2Rl
Y192cDlfaXNfcmVmKHN0cnVjdCBjb2RlY192cDkgKnZwOSwgc3RydWN0IHZwOV9mcmFtZSAqZnJh
bWUpOwogc3RhdGljIHZvaWQgY29kZWNfdnA5X3JtX25vc2hvd19mcmFtZShzdHJ1Y3QgYW12ZGVj
X3Nlc3Npb24gKnNlc3MpCiB7CiAJc3RydWN0IGNvZGVjX3ZwOSAqdnA5ID0gc2Vzcy0+cHJpdjsK
LQlzdHJ1Y3QgdnA5X2ZyYW1lICp0bXA7CisJc3RydWN0IHZwOV9mcmFtZSAqdG1wLCAqbjsKIAot
CWxpc3RfZm9yX2VhY2hfZW50cnkodG1wLCAmdnA5LT5yZWZfZnJhbWVzX2xpc3QsIGxpc3QpIHsK
KwlsaXN0X2Zvcl9lYWNoX2VudHJ5X3NhZmUodG1wLCBuLCAmdnA5LT5yZWZfZnJhbWVzX2xpc3Qs
IGxpc3QpIHsKIAkJaWYgKHRtcC0+c2hvdykKIAkJCWNvbnRpbnVlOwogCkBAIC0xMjc4LDcgKzEy
NzgsNiBAQCBzdGF0aWMgdm9pZCBjb2RlY192cDlfcm1fbm9zaG93X2ZyYW1lKHN0cnVjdCBhbXZk
ZWNfc2Vzc2lvbiAqc2VzcykKIAkJbGlzdF9kZWwoJnRtcC0+bGlzdCk7CiAJCWtmcmVlKHRtcCk7
CiAJCXZwOS0+ZnJhbWVzX251bS0tOwotCQlyZXR1cm47CiAJfQogfQogCi0tIAoyLjQzLjAKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxv
Z2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
