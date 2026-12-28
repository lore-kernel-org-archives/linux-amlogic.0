Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA925606A697
	for <linux-amlogic@archiver.kernel.org>; Mon, 28 Dec 2026 12:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K0m9+LEb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KtRD5LPW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OFnzPtBpb4mps6yXciUq6y7M+vNbKlq9Vjbhk2279ck=; b=K0m9+LEbgmUotbHwz+AhHNpnxx
	RWL2ely6HkMhDo2j/xXlGQtuPrSN6hdqiYFijAfY4M745e4QU78YU0yT+V32q9CDcj/jIfbVzhRzF
	JcC/H9uwt1yr9NhOsf/d2S7KXCU0xYqlnd29O4F/mUqGEJ5i/9YoAgP3HIt/VIiE+kYbqS83s8c2P
	Vkorx4ZE+BwhgA7nX8hiHZvybK3TDY0nkW7Fp6UIV0peOHggQBk8vP3xnEJiXXUT5W6cezZn3bkQZ
	hBOQzRqP3hwONntSYIhM6Na4ByKkbRmw6uGFDGNIwm0joaEDtRffxeHiqI13+ZBsNuTdyo21YM+qS
	izgMO9NQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAJK-00000002GW4-1g06;
	Mon, 28 Dec 2026 12:58:46 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAJG-00000002GTe-1mQw
	for linux-amlogic@lists.infradead.org;
	Mon, 28 Dec 2026 12:58:43 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4f16819c856so796263f8f.1
        for <linux-amlogic@lists.infradead.org>; Mon, 28 Dec 2026 04:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462720; x=1799067520; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y8FRMRx2EQ4MX4qIQWJc0KetuLRh0PBZjAEm30GrlG8=;
        b=KtRD5LPWiHWD0HmhSWH4o3IXNPN3XvyjAZ+iK9Sw15avfyiPFoIK3Fp+9nk9nlycRM
         LlbKK29vAOajlaMjoBQo1Mx0QSWhmuWV6gOwoWH0cHEUoANqhbazMWgU8w2SgZlcc3pO
         ZuQoN8/1FMPATG7mHYwB2StOUiBBkt17vbIOLFo4pFD1I4C6DpPoenRqV2TTEVddVNUu
         5CoOb93j4HgobMYpsqEYykeaSMNu4UDGET4LJWAldu1flOPsaOmqqQlh0tPKCDxxBmQp
         MbJw+n5Oc+zIpHTeqA4+ZwSlkzNVssixCDzhLUdip/jHnUQF9f6jMJuaG1Btz5hcYkt8
         nQrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462720; x=1799067520;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y8FRMRx2EQ4MX4qIQWJc0KetuLRh0PBZjAEm30GrlG8=;
        b=xugQueQDkU0CRj+zEuBKtzV/9V2oXJwdhXXcHWzST2hm735HiBAu4IEznUkaBP7vXx
         pPSaiLsRcQ/2LLCX+hteMd1XJ6Rwv31UxdVMWc0Oq6FkbEH9c9bhdrxWKUe3kBT5sJJ6
         B2tkGVDp0aEYrQxAc/CXWq5slxHQGPRn5iOrtAEFFhuTS3BnU2ni8N3rG40JG8KtdIEz
         7yYlNTtmqgkKkEIGarljkuX5JL1xeqNd7s1bW4/KV5d2R05ZNZmaVYuH5xa9rc9gJ8eT
         HuMoMDzE18bw778kncIUxCVZMjSvRiKluE9ddMrD0PlXLlo/xHVmaQLqaw412a2RDrR0
         kCHQ==
X-Gm-Message-State: AB4q+uHAxSRe22WK+5tVmLtwmE2VJ47LvjNCcjILyRyFYqtWwkY1rhBt
	ywPiQ5SdwRkCvfWBSrvuX/Ypnu1CIiNb/DHNwGp+piVNgFvvAyTjn8WB3VQSxPoA
X-Gm-Gg: AZFdTZecfvk6Mkpx6UEhCNHx4VMBQBBhUT+WkL5iKBzrQ7IzxltwZzhJ1PzAj1f7Vas
	9buS/zwKrFzsJI5Ak2RLitGG1Rh7jM5X9R6EyODTIOc/ghbAulUF2yTwLncToYOMzQvksW2VMDb
	YZkq3qzBzD7Kw8/ojOLwuWZ1wIWDKcDyceUNdyd47a/7+2TNRfB0DRDqv2j3bPFzaZdUVXxTPOU
	ozIMHs/pgnm+OWJG2yf6J/n+Yc2+P2eeAf6hn7Psf2qSEgXwYVl7hFW4PkqyEpcb2M29spoG92b
	nflOCW03LND1TZbqaW51pP3oPa+jpaZ3M7x56VL0CrexsE3b9ukm4lB+IfF1WZwKjeZ/ujgon6x
	oHh2uzPfHzfbaG55UngUySHaPea0aA/EwHfWDpE5iY3RDrWFOjzkS6rMSCQXpdKuG2iuanlxuLz
	4NrHvRGT0il57iLdgxTnPqRYYqVQLkF1TjDJmZN7cSfheTLt/jQReAKOdMNx/qXbUIjjI6s/hIK
	EWQm6qBrnLHtXZSXOEMhgVI0SSA2tB/jLNgR/OdSUe0z+qBw+ye+JV7kw/3g6KfADIy7qsrcFYP
	KmgQFgvvtmlOts41OgGOZX5CBkkMO2qkc9vxrT33yh8O8dAXzifz5KQb3lIB/17F3ekrWCvO
X-Received: by 2002:a05:6000:41c4:b0:4f1:532c:4822 with SMTP id ffacd0b85a97d-4f1532c4b58mr14497330f8f.17.1798462720393;
        Mon, 28 Dec 2026 04:58:40 -0800 (PST)
Received: from cachyos-x8664 ([79.117.201.6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm63306631f8f.53.2026.12.28.04.58.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:58:39 -0800 (PST)
From: Josema <jomadeto@gmail.com>
To: linux-amlogic@lists.infradead.org
Subject: [PATCH v3 2/3] dt-bindings: arm: amlogic: add Magicsee C400 Plus bindings
Date: Mon, 28 Dec 2026 13:58:36 +0100
Message-ID: <20261228125837.897791-2-jomadeto@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228125837.897791-1-jomadeto@gmail.com>
References: <20261228125837.897791-1-jomadeto@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_045842_466086_8CA9D9A6 
X-CRM114-Status: UNSURE (   7.40  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the board compatible for the Magicsee C400 Plus, an Amlogic S912
(GXM) based TV box.

Signed-off-by: Josema <jomadeto@gmail.com>
---
Changes in v3:
- Drop the sd_emmc_a override, redundant in mainline (q20x base
  already defaults to 50 MHz; the 100 MHz comes from an Armbian/
  LibreELEC kernel patch not present upstream).
- Fix the [PATCH v2] subject prefix that git send-email did not apply.

 Documentation/devicetree/bindings/arm/amlogic.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/amlogic.yaml b/Documentation/devicetree/bindings/arm/amlogic.yaml
index 3c732230bfa1..5e734be14b45 100644
--- a/Documentation/devicetree/bindings/arm/amlogic.yaml
+++ b/Documentation/devicetree/bindings/arm/amlogic.yaml
@@ -133,6 +133,7 @@ properties:
               - khadas,vim2
               - kingnovel,r-box-pro
               - libretech,aml-s912-pc
+              - magicsee,c400-plus
               - minix,neo-u9h
               - nexbox,a1
               - oranth,tx9-pro
-- 
2.98.0


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
