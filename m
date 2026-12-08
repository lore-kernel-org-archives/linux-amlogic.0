Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D2B606A31D
	for <linux-amlogic@archiver.kernel.org>; Tue,  8 Dec 2026 07:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ed4DA5zO;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=N923ELfE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XxLi5pKEupD+qfdehWWb6CP2BoQwbWWcXS4VRuHDZks=; b=Ed4DA5zOWtx3YAJJ/SC5IUMff2
	v0wnVCh+Qc9GwHyeguB7DJfjcws9AJM3uPo2nxK5Emhz2/B27lZWt32HdXeKN/RDuaxUU/Sp5ftB7
	l/bUGf1y8b6PeaJSbxWUjbVDghOfccDnWje0Dw8ujqOX6yr51/fFba9otUvZS4w66bC63DZ1/anIB
	Ws7kViP0HtItEGV7goLcuNVwtd9wLuq2QuykZPShzx7Av4ST7hOqQK0XtFPk+1tcsKimDint5U20S
	Dnn16PDY9u9Q5e+vRNmtdsLXGkvyutALi15Q2xaBsd2ab/IJtMMASfs4ivAsOhfiobdv2vUL/fV+x
	jxz4PfcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapp4-00000008PrN-2lKJ;
	Tue, 08 Dec 2026 07:41:15 +0000
Received: from mail-japanwestazon11022134.outbound.protection.outlook.com ([40.107.75.134] helo=OS8PR02CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapoz-00000008Ppo-34zI;
	Tue, 08 Dec 2026 07:41:11 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NnboXWig9iUVvVYGWYDfDI0H3u1BUOnaWPbOVhG59Jc7gej2oNv5Fcc6qwCLw2nlT8EzLJxO06uAXqpuCOamn3q6zq6nGk1dIdpjYP2MCj5urcUtiTGe3+LrK4rjOMvebiFBmRSx16UrbhYEsEXeS3jOe8zBpm4NpCRDQyg2tDqXGZUoGe35Eldhvg89n4wywncBuduL7Gq67KEYOz1Xgtj1qLYOugA2JAMI3obFWecx3hG6qPcIAHPmskOF2QU5VXcD1pj5aPuBTSVL6jA/i4ezJ87jAE9CTvChlN/x9haXF/eYzz9Xt+byXZGWWVd9JE2S2GL/OPKOYR7WGRvwxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T41aACx8Az96GOAK5j2zYuSf+SM3HIkgIT27ocqlDRs=;
 b=JnGmEqrxAFstrJZT16byl5N6a8XQENEhJQpH9b4jTCc6Qldp1zozcOHPZvg0AWzCtBv8GNJc+iMACwMr+CY8WKSEQoJWAkLLqRuPVqh0+DHVvxyzYuTsn/RWFzPTqGgXB+aqVXXm8fIu1QISMUuAqkZXFOPe2AzRyy+NfHzGPffuGy9Q9RkX50DafTep+7Qq+b3pO5Mt0NUtODvDrC0wz8o2JdJC8ztzJAnbovaK0+VqnZ+HukftX1pkx3BoCdhC4FVQqzH2yjMNRroZI5m+dPAlJTuOv5m/PQzs7ODefxCZnXEC01RAZC9hvkqdP8Wi3bIRDkyWWH/qZOQedHv99A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T41aACx8Az96GOAK5j2zYuSf+SM3HIkgIT27ocqlDRs=;
 b=N923ELfECB3helMIvwqFJpw8QAIkFJYc3eOSHuZAaOtAKTZleXRjVqJZWHtdV8d2ztMgMJWftPXaeNeAJDIZVFkDeE0ZgTmx2c9HKnnc3hsNi2ULch/EQi+Ma7k/1ilET0//+EPh1L+fAn+u68lztWnxKgBPBR4ezcfp4QyovuAuvEi+EXiDFPrG1S4dlOVNj1kHngnjw3TkO2ixoClZYyz6p7X2oxBegBfqHTlpHFckBsRkv5NpC2vLPw45O4FKRegzVKwIGEoZ9esDEIGZNCwF0EgqXoW7H1jZDFORz1O5ZFQC1IFuo8CROlV4qA+ctOOaS59MrG3VJblfWCR/gw==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by JH0PR03MB8602.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 07:41:00 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%3]) with mapi id 15.21.0662.012; Tue, 8 Dec 2026
 07:41:00 +0000
Message-ID: <ea8b5a1c-a40d-4fa5-af7a-a4e3ec65219a@amlogic.com>
Date: Tue, 8 Dec 2026 15:40:56 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC RFT v3 09/13] clk: meson: meson8: Model the PLL
 pre-divider as a divider clock
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>,
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-9-f85a4460fd80@amlogic.com>
 <179631186464.3767986.520557412389051118.b4-review@b4>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <179631186464.3767986.520557412389051118.b4-review@b4>
X-ClientProxiedBy: SE2P216CA0017.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:114::13) To KL1PR03MB7149.apcprd03.prod.outlook.com
 (2603:1096:820:ca::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|JH0PR03MB8602:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2918fd72-ca87-466a-ba60-ef9a1404ff1c
request-id: cc77cc26-e8ea-4dd4-063a-08df54fe9a8d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|7416014|376014|366016|10067099003|56012099006|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|22082099003|18002099003|11063799006|5023799004|4143699003;
X-Microsoft-Antispam-Message-Info: Yv8pDRcU5btFcHQ6VBC7bAruKv8zlKI2YekpgNupmQ7Isz26szXdFt14kl+Jttg99GUvdeO9S0wqWvxjCcYyTgeRh9y8JkqN7fujCMTZ5hylAQotSBg6PD8ycb2SndnQwqCF6uzjPhxT2sYW29Df6mm5inco1pVDCgit2w5DIY0I+TkMD0U3ZKtN1f2rlhAxf5xOn286gpcUHdXSkvYZI465L5eri+a3mdPdiLtZMJzeCZDE3HXHokADpvHWvbf9stG/EaUHYivswDvAgB2wJpSVZU8ASUC3uvcp2C84ksADnr546m/7jwD/3gbYT2M5IAYjuqJyxbnU5PRykF7SBJ5FE5J7eKpW8EI+ei23zJPmCoYxjsuZzlihVWzMJ6oCR2ynNQFrsv0KbybNeGGyPoPFZjJ7Sqpp2ZOjp+sNQ4YIg9Vo4xcxDBE8bILrwXG78va2lJiv5hbZQvFMTwRRDFLrCD67rUkUwvnSJHx85TV14MVcp+qTKgo70/IoonPTXjRZwz+foIOvwUSJIPOl/nFUSXPNrrV6ldo/OhEfwN815xfZ/sSidhkHvkW0oZCnzVkyEqLZjkVwdChB8Rokq/t3U92rtXHgOAPlY1phNfdBXUJsXsTYsRe06DLZ5FF72EBpy3W+EIC1tBYVcjZ9WHdt8MjeYvgLnyotq/u7iY8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(366016)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(22082099003)(18002099003)(11063799006)(5023799004)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Mm5Yc2JFZERJR3A4UmQ4RjlOMkh4T2N5R1VEM0xvOXNOQlkza3Nkd0pzcW0v?=
 =?utf-8?B?SEpmZ0pBN1ZNRHlrR2lzK3Y1Wm9SR3VVZ05jTjRnTFFsMzhNY1F5cWs1OEJ4?=
 =?utf-8?B?YVl6elNPaGxYcUN4TDA5OEVKbG1ERm9Rd296V0N3eEdsVmZudEl3a1NLZTFH?=
 =?utf-8?B?WGpkV1ZUL1JNUUpwKzQxc3BISGtESG1ERExUNmZTb1U5Z2RuMVNtaGd2a0Z0?=
 =?utf-8?B?bDBkSjJLR1FKNFJzR2J2QWhYNTZyVitaWFptQ1YzKzdNQWdKRWpzYWxqV3Jx?=
 =?utf-8?B?VnRXdHJpcEUrZGJNUEV6N21PTzhLMmNJZFZXWDc3MTB2NVF4WUx3Y2JaWE43?=
 =?utf-8?B?eFVJMGRza2sxRjUyYWpwTmJnczNKeDJzZmFvc3Q2NTgxT0FWMUgwQ2xpZUFz?=
 =?utf-8?B?Z3M0MUJ1ZkhQb3dyaWh5YlVORmVKcEJORXY5V0NkZkVTQkU5TDlYNm4rQWRT?=
 =?utf-8?B?TGFUcFZUR1dBVnVaRExreUVFMUZ1ZmluV29JWlFnYzV5eDhLWWd5S3lIeGJV?=
 =?utf-8?B?ZmMxdE1rWGZ1VE5QeWIvMm53bGpYS3BFQmpGVno3cUVlV2puWjE2c1QwcmUy?=
 =?utf-8?B?MDhCOS8wU1dDaktadVNPN0ZYU1JOaFNVVStLdDhXUzM5QkdsWVEwRFNBWTEx?=
 =?utf-8?B?Y1kwb3I4VitmUzlTZUhLaG1qdmtFNzg1ZUNmcm8vUWFNTzZTckw5aEMvNnYw?=
 =?utf-8?B?K0JDa1JVU1lIeGcyaWt6d29PUkNXbWFsZExlYUpjWm4veTQ3cTZFZGFyWmZU?=
 =?utf-8?B?dUJUMngxMDZYajV0VnQ4T0F0UWNxM3p4dDluLytWbUlSUnpOSk9QbDNOOUlJ?=
 =?utf-8?B?ZlRCSzRUQ25Id0I0d0Jpc1Q0R2xseFJNaEpHWXNLcVNrYTBSN3k4NXJMalRE?=
 =?utf-8?B?SUxEcjI3bk5BQ2JaRVdiczJRVkh3V1dOSG1INFE3dnUzMUpvZmx0R0xWeFgr?=
 =?utf-8?B?bFFvQzlLeS8xSlVwbnVOMXlDYkVSVUFkS3Y5K2V6S3JIUXNFSGtBcXg4aXFl?=
 =?utf-8?B?bkhaK1J1MVRIL0tmaGVMODFDbXFqRE11N2FIRy91VnN5N212ZFI0dVVnZ0ky?=
 =?utf-8?B?di9kcUplMmVRR3ZHWDArZFNJdFg4RTR5K0hTV05wSWZFRnN0cUtWU2NzTzJQ?=
 =?utf-8?B?RlJRZU1aUHl0dHhZTUg4R1puVUsrRkhwcHRDZUVYY1pMTXVBTUk5eS80T3dj?=
 =?utf-8?B?MnphWDlEUkZ0V2xxb2JqSkNZZnNCT2NFTFlSNlRQa0ZiT0ZZZEt4dHg4d2k5?=
 =?utf-8?B?UTY5Vm9Da3BRamdlMDVQdGRkNTF2dkE0cnV0UndXeTVHa2tzNlE3VXh6WG8v?=
 =?utf-8?B?bzBFdkUzZDJYWWhWMURCRlpRSEtJMExZaFlMb0JWTWdwc2puK2Nkdk50OWtK?=
 =?utf-8?B?NFNxZE1sVWhEdVRpSC8rQmo0L1VRd21XRjNsZ0xwWmRwL0VyNEtwakJqRHky?=
 =?utf-8?B?dVk3eTZ2QURCUDVsMlZZc2x6akRSMm9SSUpJTFpRMWRZTUJRNTlWNXBrTHR1?=
 =?utf-8?B?Vmk5U0tXekxvN2kyM3VQdDlkUXZNV0R6NzYzZmFrcmxYYzE3VDFQT2xQUWly?=
 =?utf-8?B?VEQ4ekNINDg1YStTbXdBRDYzSFE2VS9jdkVMdXpsL0RoZmQ5NEJTVGViSzFU?=
 =?utf-8?B?U3NQQnhOTkJmZFBqdktXQ2hnV0FTekxaVWZ2UW83dFBWNkkrWmtZQ0lQRlNH?=
 =?utf-8?B?YVZta3J4YjBCTGNIQldXajM2L0hpN2FnNzgzODhoVGNqZnc3cGt4eW9DTU53?=
 =?utf-8?B?ZmZOMW5sM1p2QmhsNmhSMjhNb1B3MkpaV0dqTFV3azBTWVZ0cTAzNU9vYUIv?=
 =?utf-8?B?SENjTkErYU5lVWt5OGdQaDJkUUxqMGNUcS9sZklJRGxURkxlcEprMHkrK3Rh?=
 =?utf-8?B?b25JRzF1SGoyd0VEV3FncTI5bnpQNERqUSswVXhZQkR2bXJiMnhLZW56UHBF?=
 =?utf-8?B?NjJ0Wk00MWJUTUplcVFWZDUxalZtaUk2Q005YnZ4VGpPR21nOUllNUZHY0Z1?=
 =?utf-8?B?eEx2WG9vRnlsR21BQnZZSVBEd0dJSEY4aHVTamZZaXJqcUlMRU1mQzc1Y1Jj?=
 =?utf-8?B?dXV4ZjVVNlA1dkY5aTlPanF2LzJXT1BuUEM1bnNNclNQOE84R05uTndRRDFW?=
 =?utf-8?B?TDNvUmV3VmZlMFNuZmhoSjUzM01leVJLREhSVHRCWDFaMS9EOWg1bzl4R2Vv?=
 =?utf-8?B?MFBrU01SeEI4aDJ4cXBuQldIU3ZSNUpLVG81UFYwYUFjeXAzc1VUa3lKais4?=
 =?utf-8?B?cEtkK2o2WU0vREorZVJ0RnEzTC92UFdURTdRU1hub2xrdWM3V0tnc3NEdmRj?=
 =?utf-8?B?cVZKcTkwVmYrdUFLVVZzMW9kQlhjUTBrN3NOM29Edit3aWJiZEZQdz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cc77cc26-e8ea-4dd4-063a-08df54fe9a8d
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 07:41:00.2703
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EiC7Cgn/Ml1FTIgC0D5w4WP32btRpxFcY5PJrgkO6nxhQlqUX404bfAb9AC0qJN/zBFaCtTDgRr6CLM8ZMHpBA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: JH0PR03MB8602
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_234109_781644_F392E620 
X-CRM114-Status: GOOD (  14.07  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ck9uIDEyLzMvMjAyNiAxMTozMSBQTSwgSmVyb21lIEJydW5ldCB3cm90ZToKPiBbIEVYVEVSTkFM
IEVNQUlMIF0KPgo+PiBUaGUgcHJlLWRpdmlkZXIgaXMgY3VycmVudGx5IGRlc2NyaWJlZCBieSBh
IGRlZGljYXRlZCBuIHBhcmFtZXRlciwKPj4gYWx0aG91Z2ggaXQgaXMgYSBwbGFpbiBkaXZpZGVy
IGJldHdlZW4gdGhlIGlucHV0IGNsb2NrIGFuZCB0aGUgRENPLgo+Pgo+PiBNb2RlbCBpdCBhcyBh
IHJlZ3VsYXIgZGl2aWRlciBjbG9jayBhbmQgbWFrZSBpdCB0aGUgcGFyZW50IG9mIHRoZSBEQ08u
Cj4gTWFydGluLCB5b3UndmUgYmVlbiB0aGUgbW9zdCBhY3RpdmUgbWVzb244IHVzZXIuIEFueSBj
aGFuY2UgeW91IGNvdWxkIHRyeSB0aGlzIGFuZAo+IGxldCB1cyBrbm93IHdoYXQgeW91IHRoaW5r
ID8KPgoKWyAuLi4gXQoKPj4KPj4gKy8qIFRoZSBHUCBQTEwgbmVlZHMgcHJlLWRpdmlkZXIgMyB0
byBhY2hpZXZlIHRoZSB0YXJnZXQgZnJlcXVlbmN5IDM2NE1oeiAqLwo+PiArc3RhdGljIGNvbnN0
IHN0cnVjdCBjbGtfZGl2X3RhYmxlIG1lc29uOGJfZ3BfcHJlZGl2X2Rpdl90YWJsZVtdID0gewo+
PiArICAgICB7IC52YWwgPSAzLCAuZGl2ID0gMyB9LAo+PiArICAgICB7IC8qIHNlbnRpbmVsICov
IH0KPj4gK307Cj4+ICsKPj4gK3N0YXRpYyBzdHJ1Y3QgY2xrX3JlZ21hcCBtZXNvbjhtMl9ncF9w
cmVkaXYgPSB7Cj4+ICsgICAgIC5kYXRhID0gJihzdHJ1Y3QgY2xrX3JlZ21hcF9kaXZfZGF0YSl7
Cj4+ICsgICAgICAgICAgICAgLm9mZnNldCA9IEhISV9HUF9QTExfQ05UTCwKPj4gKyAgICAgICAg
ICAgICAuc2hpZnQgID0gOSwKPj4gKyAgICAgICAgICAgICAud2lkdGggID0gNSwKPj4gKyAgICAg
ICAgICAgICAudGFibGUgID0gbWVzb244Yl9ncF9wcmVkaXZfZGl2X3RhYmxlLAo+IFlvdSBhcmUg
Z29pbmcgdG8gZGl2aWRlIGJ5IDMgYW4gZXh0cmEgdGltZSB3aXRoIHRhYmxlIHVubW9kaWZpZWQK
CgpHb29kIGNhdGNoLiBBdCB0aGlzIHBvaW50IG9mIHRoZSBzZXJpZXMgdGhlIHRhYmxlIHN0aWxs
IGNhcnJpZXMgbiA9IDMsIHNvCnRoZSBwcmUtZGl2aWRlciBhbmQgdGhlIHRhYmxlIHdvdWxkIGJv
dGggZGl2aWRlIGJ5IDM6CgogwqAgwqAgMjQgTUh6IC8gMyAocHJlZGl2KSAqIDE4MiAvIDMgKHRh
YmxlKSA9IDQ4NSBNSHoKClRoZSB0YWJsZSBlbnRyecKgIHdpbGwgYmUgc2V0IHRvIG4gPSAxIGlu
IHRoZSBzYW1lIHBhdGNoIGluIHY0LCBzbyB0aGUgCnByZS1kaXZpZGVyCmlzIHRoZSBvbmx5IG9u
ZSBkaXZpZGluZywgYW5kIHRoZSBmaW5hbCBwYXRjaCBjb252ZXJ0cyB0aGUgdGFibGUgdG8gYQpw
bGFpbiBtdWx0aXBsaWVyIGFycmF5LgoKVGhlIHNhbWUgcHJvYmxlbSBleGlzdHMgZm9yIHRoZSBB
WEcgUENJZSBQTEwgaW4gcGF0Y2ggNCAodGFibGUgbiA9IDMgd2l0aAphIC8zIHByZS1kaXZpZGVy
KSwgc28gSSBmaXhlZCB0aGF0IG9uZSBhcyB3ZWxsLgoKPgo+IC0tCj4gSmVyb21lCgotLQoKSmlh
bgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4
LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpo
dHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
