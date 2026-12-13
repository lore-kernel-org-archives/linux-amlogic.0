Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2AC360A261A
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 11:25:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K+qx4q0H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=aT6FQEwAeX4atGmv7bGrOFFE8SN6kgi2xcBP4upNPtc=; b=K+qx4q0HaxUGvkjB0ddi2jdWv6
	/n8vTophzZqsTJvrRbWFSzqi/S/3PXGkGrf50J4S48stAb+Toj7O1UjYk+OEMtBXrFDsAq2m0kY8L
	YdDr9KoSR3jgolJ5htgHPjVfrSfDuaXoINR/w3Bui/4oxm2MX2BOLlzlVvVNVyK2ZIa1l2vpMX7sz
	6ajdFWjTI220VMx1B0QEfjJEFfjR+wKs9LUDz1y/Crh9Zl3H6h3eNHNi4eYVeyxxgHW+h72Iks23W
	mymsBhH/9HfgB6e/M6NmVniGSnLcggMZg21jhN84LCFhL95hDG1LrxMebHWS84PJaYqIj+3lSbcU1
	bYs5THmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhb-00000004gU5-3IWC;
	Sun, 13 Dec 2026 11:25:15 +0000
Received: from mail-wr1-f46.google.com ([209.85.221.46])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhZ-00000004gRg-2dn0
	for linux-amlogic@lists.infradead.org;
	Sun, 13 Dec 2026 11:25:15 +0000
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo1563706f8f.0
        for <linux-amlogic@lists.infradead.org>; Sun, 13 Dec 2026 03:25:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161111; x=1797765911;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BxRgZWhwHsxiDo6fL2qQK6YO25bSXa0cq+1/gpXK8NA=;
        b=iZNSXRNCNbbwbFOCjyNHa245Y4VFALS0gDBg5JEf+ETLIN3NV6jXnQOzPO505hD3Rh
         q0cmrXbIBpoakygIxikGThwzSIWPpubN00a6dwUoQ57rGqTyXY/NiV/kF4RCyHJOWALL
         K89b1UuekS4kUdjT3+mKYPauUNJ9LcDMIGtPcmRkcjLwMT5zFBqgetrA6d5SYgP9Cf/Y
         FKchw9TOu1vg6xafnJ3YTC8CoyZjPHTPTNCHlLKO6mGaa483pMWgFqqjdFS8f4udCLbP
         9f70xjzC3hVs402pRNUqnp3dE6SNTSpa4X+qTDG8Mttrov3EdKW99di5myk2RrkuD0tY
         kjcw==
X-Forwarded-Encrypted: i=1; AL+hErGNsklF0jbjb67XEIrzizYQPi8pPHSQnjM3rqn7CavMIyQ6Ih8ld8MdlxdCOfDg2t3mPzoRNjl6BUeib354@lists.infradead.org
X-Gm-Message-State: AB4q+uF5bByFUx997iOyfGmXe+xXlX7ogp37J3Lyorib8GiiHx4Li5In
	smbwOrBDe8hMQKUu9CdvVicQG3nCgmyMffTdN5W706f8ZZ1xwVM6Kr0U
X-Gm-Gg: AZFdTZePOa9ATLB0VN4CatSvGR2Z3eu4K0j2YY4OqvUGukYUFAHT8K/hxdX1Kfl7Bp4
	AvAF5Mag0fZO3r7q6mgC5jBsxWA+tiKJimTwwIVd2LqdKoNyQj8gqb4e2KzcCPfeSllWKLiywnx
	9vBDoJpvJXH3G/RQPU5jt8DlF8gLzh9t4a35yUV+pB9udN48+HLJ3uBdsShNJUTngSizJ+bh+Fx
	OVKLSg6sjjrZdaTKy+D933QMJgfV7FfAoYme5I7wxD/y0ivCJf/MRAWR9FLZBLZVZBN/a0julj6
	7cWz9I/eAVs3iF7bE9g8oklHJPfrZjWYeTXfnGUgCI77AbXvjm1d8uUX7peynbvuMhWHPtJInXM
	jjbuiKDcNjUsptxANfpwEGyQtUGNt/aJZaAMIDd6zUe3uh3ttGY0cf4YXZnhrhl9//nfa+7iKMc
	5Tvku0lJkVqauvuXL5YmsEBsoyvTUm6ILEDn7ZThinpf9uA9OW3oIJTGCyqKSqS13WQ3PPeP+us
	BolLrQEDjQ31A8toEuocEY7nuX8eud4Y9xh+kDo0aqY+Dl7PjAn1HiWPceaMqLCuf1vwhWQTH2t
	NdotkLO+8Ysjeshw3dKvfnNVmyn3Xggi96I+WTwloN4tAqB2PMNzbx/6zvsZzRgUUrxmATO3SvH
	vqu23Hkd6HxHQlTsoeJVjkuuw
X-Received: by 2002:a05:6000:2912:b0:498:364d:7509 with SMTP id ffacd0b85a97d-4e4b73e0eacmr8002000f8f.24.1797161111340;
        Sun, 13 Dec 2026 03:25:11 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:10 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 00/10] Add USB support for the Amlogic T7
Date: Sun, 13 Dec 2026 11:24:59 +0000
Message-ID: <20261213112510.961141-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_032513_691373_3F86A122 
X-CRM114-Status: GOOD (  24.41  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Amlogic T7 (A311D2) has the G12A USB 2 PHY, the G12A USB3 + PCIe
combo PHY, and two Corigine dual-role USB controllers. In the host role
each controller is a plain xHCI. This series adds the host role for both
controllers, both USB 2 PHYs and the USB 3 lane of the combo PHY, and
enables the three USB ports of the Khadas VIM4.

Patches by tree:
 - phy: 1, 2 (USB 2 PHY), 7, 8 (USB3 + PCIe combo PHY)
 - usb: 3, 4 (controller binding, xhci-plat)
 - clk: 9 (PCIe PLL rate table)
 - amlogic: 5, 6, 10 (device tree)

Without patch 9, the assigned-clock-rates of patch 10 fails when the
bootloader left the PCIe PLL running at another rate. The USB 3 port
works either way, because enabling the PLL already gives 100MHz.

The series is based on next-20261211. Patches 1 and 2 build on the S4
support in the phy tree ("phy: amlogic: meson-g12a-usb2: add S4
support"); the T7 PHY is close to the S4 one. Patch 6 only has context
from the VIM4 thermal changes in the amlogic tree.

Notes for review:
 - Each USB 2 port has a small block of control registers (power-on
   reset, host mode, PHY ready) at 0xfe03a000 + 0x20 * port. The vendor
   driver handles them in its PHY driver, and so does this series: they
   are the second register range of each USB 2 PHY node. The USB 3
   registers of the same block (0xfe03a080) are the second range of the
   combo PHY node. No range is shared between nodes.
 - The controllers can also be USB devices. Mainline has no driver for
   the Corigine device controller, so only the host role is supported.
   The binding already includes usb-drd.yaml and the board sets
   dr_mode = "host", so device mode can be added later without changing
   existing device trees.
 - The controllers report 64-bit addressing but use only the lower 32
   bits (patch 4, XHCI_NO_64BIT_SUPPORT, as on R-Car).
 - A warm reboot left the USB 2 PHY stuck; a reset pulse does not clear
   it, holding the reset does (patch 2). The combo PHY gets the same
   treatment (patch 8).
 - Patch 4 sets XHCI_RESET_ON_RESUME because the USB power domain can
   be switched off in system suspend. Suspend is not tested on the
   VIM4.
 - Patch 8 sets bits 18:17 of combo PHY register 0x18 to 2, as the
   vendor driver does. Neither the vendor code nor the datasheet names
   this field.

Tested v3 on the Khadas VIM4 on next-20261211 (plus the pending VIM4
ethernet device tree patches):
 - USB 3.0 socket: SuperSpeed, 195-208 MB/s read (O_DIRECT) from a USB 3
   flash drive, plugged in while running
 - USB 2.0 socket (on-board hub): keyboard and mouse receiver
 - USB-C port, host role through a powered hub: card reader (45 MB/s
   read), flash drive, network adapter detected; devices plugged in
   while running
 - reads on both controllers at the same time
 - unbinding and binding both host controllers, and a warm reboot
 - no interrupts while idle without devices, no errors in the log

Tested on the Khadas VIM4 (v2): on next-20261130 without clk_ignore_unused,
also after unbinding and binding the host controller; on next-20261127
after warm reboots; and on v7.4-rc4 after a cold boot:
 - USB 3.0 socket: SuperSpeed, 99-110 MB/s read from a USB 3 flash drive
 - USB 2.0 socket (on-board hub): 44 MB/s read with the same drive
 - USB-C port, host role through a powered hub: flash drive (41 MB/s),
   network adapter (287/343 Mbit/s with iperf3), card reader
 - hot plug; no errors in the log

Changes since v2:
 - patch 2: sleep instead of busy-waiting while the PHY is held in
   reset (Sashiko)
 - patch 4: add XHCI_RESET_ON_RESUME (Sashiko)
 - patch 5: the controller interrupts are level high, as on the other
   Amlogic SoCs and in the vendor S4 tree; same in the binding example
   of patch 3 (Sashiko)
 - new patch 9: rate table for the T7 PCIe PLL, so the 100MHz
   assigned-clock-rates of patch 10 no longer fails (Sashiko)
 - Reviewed-by from Neil on patches 2, 4, 5, 6, 8 and 10. Neil's tags on
   2, 4 and 5 and Rob's tag on 3 are kept with the small changes above
 - rebased on next-20261211
 - not changed: xhci-plat does not check dr_mode (Sashiko). Only the
   host role is supported, see the notes above

Changes since v1:
 - patch 3: clocks before interrupts, and power-domains right after
   interrupts, in properties, required and the example (Rob, Sashiko)
 - patch 5: the controller node properties follow the same order
 - Reviewed-by from Rob on patches 1, 3 and 7
 - rebased on next-20261208

v2: https://lore.kernel.org/all/20261212103055.170862-1-tanure@linux.com/
v1: https://lore.kernel.org/all/20261129092810.146043-1-tanure@linux.com/

Lucas Tanure (10):
  dt-bindings: phy: amlogic,g12a-usb2-phy: add the T7 compatible
  phy: amlogic: phy-meson-g12a-usb2: add T7 support
  dt-bindings: usb: add the Amlogic T7 USB controller
  usb: host: xhci-plat: add Amlogic T7 support
  arm64: dts: amlogic: t7: add the USB controllers
  arm64: dts: amlogic: khadas-vim4: enable the USB ports
  dt-bindings: phy: amlogic,g12a-usb3-pcie-phy: add the T7 compatible
  phy: amlogic: phy-meson-g12a-usb3-pcie: add T7 support
  clk: meson: t7: add a rate table to the PCIe PLL
  arm64: dts: amlogic: t7: add the USB3 PHY

 .../bindings/phy/amlogic,g12a-usb2-phy.yaml   |  53 ++++++---
 .../phy/amlogic,g12a-usb3-pcie-phy.yaml       |  46 +++++++-
 .../bindings/usb/amlogic,t7-usb.yaml          |  78 +++++++++++++
 .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts |  14 +++
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi   |  63 ++++++++++
 drivers/clk/meson/t7-pll.c                    |   7 ++
 drivers/phy/amlogic/phy-meson-g12a-usb2.c     |  95 +++++++++++++--
 .../phy/amlogic/phy-meson-g12a-usb3-pcie.c    | 108 +++++++++++++++++-
 drivers/usb/host/xhci-plat.c                  |   7 ++
 9 files changed, 439 insertions(+), 32 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
