Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B03606A323
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 10:18:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D+Xq+ZVi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fk3DFWPP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0byS8gDRAYEpKnP9bD0Zyjr1nV+rgV44n0XdVOqoedU=; b=D+Xq+ZVi+oe+YRhw94jEUWDjs6
	zRzTu8GQohK12h+ocBglCpSHgx0JAcMzTUGoKgSOlIVutR9QrUwFV3oBxrvdE7iHLLoL4PMGg4ZAo
	qx/g489I0ytfV0eS1SWtSAgDPEig4CzcVjnoO7uJTIwmhurqjuXXL6wwBFmJ6jFhQ9vrEZ4jm3Lur
	uN40RJJze2GYBss+APd+w64mNl/Mdy8E7iBZjhCjzlyy3YKfirdRq0MIQQfyIdF/uw4qa4o1RE6kj
	GD5PnkAJaPwH1bjtHSUcidwUfB7uVDOdgT9o/CZplSu76fbdjxaDGiLmjJcCd5v3UaMUrqwHwHvXU
	uGnIPNtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhPj-0000000B89S-0JM1;
	Wed, 02 Dec 2026 10:18:15 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhPh-0000000B88v-2Oqn
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 10:18:14 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so65543765e9.3
        for <linux-amlogic@lists.infradead.org>; Wed, 02 Dec 2026 02:18:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206692; x=1796811492; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N2dyO0IdrZuZENVsm0RjoWW8hVeLLwMBId0sO/+KlLw=;
        b=fk3DFWPPHRVd3fIAKyHd87ocHKgW7OxHlgXDSoZ3TgFAR4/AmhsN1TwnH0MAuSeuqK
         KepFB/DqHIKJKCOSv9VFjggMNxDfD+kxqVIndVXpdPLf5JB3TfXxtl2IYkJBhLDys0ke
         TmPIRGKo1Z3sCN5x3Qzc7Kc/ViycoNqd0URn3jR1VQVAofmSq8uacBZ+a4tcOxQZg8uX
         iybb8obkIT9aTwum4bgVpoU0E5xsx3hm4YxO246Qb9li7X938ValWM318OzCTU2CUDxN
         KmWl/7T1vGBgkZdQ/kJvfH2vmbz9yzx+SQ6FyoYbqi9JGftjVo2h7YJSwP2QauM7uSYY
         7s5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206692; x=1796811492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N2dyO0IdrZuZENVsm0RjoWW8hVeLLwMBId0sO/+KlLw=;
        b=WHvMreVpHt6J5Xs30xr4o7l3kq1gAfv6aXzLJ1rApmngCSK1/GkZvDsP/cL0qYt3nY
         dfBGsp+6GY1BgcsAqs5JtLZG353biSJDe6BvzmTyhx+KYKzXMgHUe3mg18urMugJUVSF
         cw97LKvkHERA8MmheB5+I3IooA8KLq3GRv39+mJBm7mffKvqtGvxe8GgAP09yOXUnQIF
         sx6GjPglclQmHZrUpmrb5gVz3S6tyrpMGYi0gVk+HE0CK0LCubpHVGcugFDoRbOomy6o
         wVvpdljgmbipiu8L0DeKZLwMghu+dGV553B9TmPu4xc3ORDyqQPzVX1nrFPD0fFZx5ZB
         tIzA==
X-Forwarded-Encrypted: i=1; AL+hErF6jccCUL+koXNmvjsuFGnO3wvnupQIuPvr72JE6Lnaq+f/SJ0Bdp2UdDs3vw8XkUJrPF1Uau6ReDTKoKPD@lists.infradead.org
X-Gm-Message-State: APuU4Z94taUrYKtPFTsJfY6WDTk6VnUkr8r4k67tQ+zc9j8Yb+ygpLyh
	A9dL/05YVOpRyGsdvch0FTvmQ4SMvBZftqSRlho4Jl2hzfBq7suzpgOt
X-Gm-Gg: AZFdTZdVd4W0uAwFL4ROeItgYpWyt9ChlVeDyqpcQ+AWG39qpaZ7t+5sKlG08REw1fI
	gsE/2DaUB7aSAyfvvMT+op3ZBOxgBQNPPmWtDlGvqFbDf8pwTxcT74jqQCR2t6F1Xuq4TRag0EW
	6gaRfCKx0TeOwYbuZNsaFXaADprKtdcu2f/vR0HoFU73/d5RFqckySg0Bnn+8vYrsYNyeYBubFT
	lkrQhN5nfEiJne9i+avyPX67RMpk8XeViuILWHagYKz1WVexEM8Lhah9gXgmnoVvIktLprE4RQH
	r1WQD5xTVXzzeqgQvNuTUkvLuknjbt/xeZvVP7muCnJo11CK9EBBa2VXzD2n+1xMs9xhri6aQhR
	VXYkkzpfJp8Yr8M8yOkMgqc/IjYRyX+NVEWFwDwU+gBw2X/YvUOYLzZXLoyvBR4ACA3fiQQJuPu
	6ckJEIgWr6+bLvmaVG7MrG00l+xAU77bm9jvzzF9+FaNaN9e2XEW0Zba5wkcXVHcaroLiGaEtCa
	PHxtNWTN2Y3N2y8ztY0TFRPs1gEMH9oSVTRGeAbc4k6F2rJl6dNKOxNQCJCDqxaHmxVeQxKNGbz
	Z/NTmx2VJLDu8IjZG4kkyhiqo/XnVWRAeyL3RqmCeKby6A==
X-Received: by 2002:a05:600c:46d3:b0:4bb:5c92:ce12 with SMTP id 5b1f17b1804b1-4bb88812200mr856749115e9.17.1796206691699;
        Wed, 02 Dec 2026 02:18:11 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb97e5356sm430354255e9.4.2026.12.02.02.18.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:18:10 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v14 00/30] crypto: amlogic: add support for G12/AXG/A1/S4 and misc fixes
Date: Wed,  2 Dec 2026 11:18:09 +0100
Message-ID: <20261202101809.119906-1-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129-wapiti-of-mysterious-snow-52050c@quoll>
References: <20261129-wapiti-of-mysterious-snow-52050c@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_021813_629987_245FF843 
X-CRM114-Status: GOOD (  11.52  )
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krzysztof,

Thanks for the review.

> I see here two versions clamped.
>
> Do not attach (thread) your patchsets to some other threads (unrelated
> or older versions).

You are right, sorry about that.  v15 is sent as its own thread.

> Incomplete DCO.
> Also, missing sign off.

Fixed.  I appended my Signed-off-by trailer to every patch carried over
from Alexey, so the DCO is complete now.

> Honestly, we don't do this for each binding.  ... clocks can be after
> interrupts ...

Agreed, the "keep standard property order" binding patch is dropped;
clocks are left after interrupts as before.

I also went through the remaining automated-review (Sashiko) reports
against v13/v14 and either fixed them or checked them:

  - fixed: hasher double completion / DMA context, per-flow completion
    initialized before the IRQ, key/IV descriptor sizing, CBC IV reload on
    every hardware kick, per-request key/IV buffer, algorithm pointers
    cleared on unregister, and the bus clock is enabled again;
  - not an issue here: the reported key/IV DMA length (ctx.keyiv.len
    already covers the CBC IV) and the sg_virt()/sg_dma_len() coalescing
    (no IOMMU, dma_map_sg() keeps entries 1:1 on these SoCs).

Thanks,
Jose

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
